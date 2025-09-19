install minikube
-----------------------------------------------------------

# Download latest release
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64

# Install to /usr/local/bin
sudo install minikube-linux-amd64 /usr/local/bin/minikube

# Remove downloaded file
rm minikube-linux-amd64

# Verify
minikube version
---------------------------------------------------------------------------
install kubectl
-=================================================================================================================================
# Download latest kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

# Install to /usr/local/bin
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Verify
kubectl version --client
-----------------------------------------------------------------------------------------
start minikube
===============================================================================================================================
# Ensure Docker is running
sudo systemctl enable --now docker

# Start Minikube with Docker driver
minikube start --driver=docker
-------------------------------------------------------------------------------------------
verify cluster
=====================================================================================
minikube status
kubectl get nodes

