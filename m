From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nvidia: allow compute workloads
Date: Fri, 14 Mar 2025 05:44:06 +0000
Message-ID: <248801.c2723652103@nixpkgs.nixlore.dev>
In-Reply-To: <248801@nixpkgs.nixlore.dev>
References: <248801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248801#issuecomment-2723652103
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed variant I have been running locally for ~1yr.

Useful for Kubernetes & VFIO as well now, i.e.
```
sudo modprobe vfio
sudo modprobe vfio_iommu_type1
sudo modprobe vfio_pci

sudo systemctl stop nvidia-persistenced
echo 0000:XX:00.0 | sudo tee /sys/bus/pci/devices/0000:XX:00.0/driver/unbind
echo 0000:XX:00.1 | sudo tee /sys/bus/pci/devices/0000:XX:00.1/driver/unbind
echo '10de XXXX'  | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
echo '10de XXXX'  | sudo tee /sys/bus/pci/drivers/vfio-pci/remove_id
echo '10de XXXX'  | sudo tee /sys/bus/pci/drivers/vfio-pci/new_id
echo '10de XXXX'  | sudo tee /sys/bus/pci/drivers/vfio-pci/remove_id

echo 0000:XX:00.0 | sudo tee /sys/bus/pci/devices/0000:XX:00.0/driver/unbind
echo 0000:XX:00.1 | sudo tee /sys/bus/pci/devices/0000:XX:00.1/driver/unbind
echo 0000:XX:00.0 | sudo tee /sys/bus/pci/drivers/nvidia/bind
echo 0000:XX:00.1 | sudo tee /sys/bus/pci/drivers/snd_hda_intel/bind
sudo systemctl start nvidia-persistenced
```
