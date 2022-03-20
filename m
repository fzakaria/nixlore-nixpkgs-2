From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add vaapi support
Date: Sun, 20 Mar 2022 21:24:07 +0000
Message-ID: <162660.c1073351792@nixpkgs.nixlore.dev>
In-Reply-To: <162660@nixpkgs.nixlore.dev>
References: <162660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162660#issuecomment-1073351792
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer this seems to cause a collision if you have `vaapiVdpau` in your `extraPkgs`:
```
╭─jaen@hotaru ~/Config <adding-hotaru*>
╰─$ build-config hotaru
warning: Git tree '/home/jaen/Config' is dirty
opengl-drivers> error: collision between `/nix/store/vzfmnjp5hfrc5abxgyy0l0k2i3mr6h0n-nvidia-vaapi-driver-0.0.5/lib/dri/nvidia_drv_video.so' and `/nix/store/00vmqxab9wna8d0f5470w3jbd5r5rp54-libva-vdpau-driver-0.7.4/lib/dri/nvidia_drv_video.so'
error: builder for '/nix/store/pljvxxb36biyzq36sd2ljz82212pl3am-opengl-drivers-32bit.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/vzfmnjp5hfrc5abxgyy0l0k2i3mr6h0n-nvidia-vaapi-driver-0.0.5/lib/dri/nvidia_drv_video.so' and `/nix/store/00vmqxab9wna8d0f5470w3jbd5r5rp54-libva-vdpau-driver-0.7.4/lib/dri/nvidia_drv_video.so'
       For full logs, run 'nix log /nix/store/pljvxxb36biyzq36sd2ljz82212pl3am-opengl-drivers-32bit.drv'.
error: 1 dependencies of derivation '/nix/store/xrjs7wkafzn2363g2chq3giyzp5jm8fp-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q9dsh73qz0vl30mb0m5b85z62d4hymmr-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wp39vr281lfkj3dn29rabri15rvzvjw6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5p1gbmj71vmsjbw2lqi0am9n8i5bp79l-nixos-system-hotaru-22.05.20220315.3eb07ee.drv' failed to build
```
should I make a new issue out of that?
