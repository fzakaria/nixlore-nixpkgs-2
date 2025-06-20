From: "sash-a" <sash-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Fri, 20 Jun 2025 07:19:45 +0000
Message-ID: <241316.c2990097379@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2990097379
X-GitHub-Login: sash-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a very similar issue. I've tried both docker and podman and both give similar OCI runtime errors as @BeatScherrer.

They both work with the GPU when not using distrobox.

When running `distrobox create --name test --additional-flags "--device=nvidia.com/gpu=all" --image ubuntu:latest` with **docker** I see an error:

```
Error response from daemon: remount-ro /home/sash/.local/share/docker/overlay2/454db2c2f6daa6401a7febfbf66f2378107431cb08662c946ba4e7bab638f074/merged/etc/resolv.conf, flags: 0x5021: operation not permitted
```

Which I don't see using **podman**, create works without an error

When running with **docker** I see this error:

```
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-06-20T08:50:12+02:00" level=info msg="Symlinking /home/sash/.local/share/docker/overlay2/9ee2cd66fc6e66a797e1eb6e992454d123cd263a68b2e204a9795242d381eff9/merged/nix/store/rj2mix0xb1p8jsd3dzhcqs7kzans34h9-nvidia-x11-570.144-6.12.30/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-06-20T08:50:12+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/rj2mix0xb1p8jsd3dzhcqs7kzans34h9-nvidia-x11-570.144-6.12.30/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /home/sash/.local/share/docker/overlay2/9ee2cd66fc6e66a797e1eb6e992454d123cd263a68b2e204a9795242d381eff9/merged/nix/store/rj2mix0xb1p8jsd3dzhcqs7kzans34h9-nvidia-x11-570.144-6.12.30/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: test
```

And with **podman** I see:

```
Error: OCI runtime error: unable to start container "3d88e6557df90b8261be5221afe4a9777dafd9e18c03f57a65cd606a5ee1b1f6": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-06-20T07:18:31.283736Z"}
```

Anyone have any ideas for how to fix this?
