From: "BeatScherrer" <BeatScherrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Tue, 06 May 2025 11:44:20 +0000
Message-ID: <241316.c2854266043@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2854266043
X-GitHub-Login: BeatScherrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generating `sudo nvidia-ctk cdi generate`

resulted in more issues:
Creating the container with `distrobox create --name arch --additional-flags "--device nvidia.com/gpu=all --security-opt=label=disable" --image archlinux:latest` worked but entering the container failed:
```
→  distrobox enter arch
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-05-06T13:42:51+02:00" level=info msg="Symlinking /var/lib/docker/overlay2/de734b7685a59674dd776e0aa0a5719cb7bdba78e44ca0cace1341a80a5b8b34/merged/nix/store/xz7955lvqci38a5fgwv4vdj8hcbfdnqx-nvidia-x11-570.133.07-6.14.2/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-05-06T13:42:51+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/xz7955lvqci38a5fgwv4vdj8hcbfdnqx-nvidia-x11-570.133.07-6.14.2/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/de734b7685a59674dd776e0aa0a5719cb7bdba78e44ca0cace1341a80a5b8b34/merged/nix/store/xz7955lvqci38a5fgwv4vdj8hcbfdnqx-nvidia-x11-570.133.07-6.14.2/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: arch
```

running docker command directly works though:
```
→  docker run --rm --device nvidia.com/gpu=all --security-opt=label=disable archlinux:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 3060 Laptop GPU (UUID: GPU-f8b02fb5-c3b8-2793-cba1-f6277d2f3989)
```

I'll keep on trying to fix this, had to move to an older generation to be able to work.

EDIT: This left me in quite an awkward situation. I get broken `/var/run/cdi/nvidia-container-toolkit.json` config. Copyting the `nvidia-container-toolkit.json` content of an older working generation fixes it but I'm not sure how to configure the proper file in newer generations... In case anyone has an idea about this or ran into the same issue when fiddling with this.

I'll need to take my work laptop home to work on this, since I dont have an nvidia GPU at home. Still on it...
