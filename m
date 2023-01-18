From: "aashish-fuse" <aashish-fuse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect URL to the NVIDIA Vulkan beta driver in nixos-unstable.
Date: Wed, 18 Jan 2023 15:30:31 +0000
Message-ID: <211413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211413
X-GitHub-Login: aashish-fuse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta* form *nixos-unstable*.

### Build log
```
$ nix-shell -p linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta

these 2 derivations will be built:
  /nix/store/skghbsv8k5323fia20pjn3rp2c0i4v5a-vulkan-beta-5254704-linux.drv
  /nix/store/wzxln8h7kyam2y0nldlzcpfc9rqdq5b7-nvidia-x11-525.47.04-6.1.3.drv
building '/nix/store/skghbsv8k5323fia20pjn3rp2c0i4v5a-vulkan-beta-5254704-linux.drv'...

trying https://developer.nvidia.com/vulkan-beta-5254704-linux
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0 64629    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download vulkan-beta-5254704-linux from any mirror
error: builder for '/nix/store/skghbsv8k5323fia20pjn3rp2c0i4v5a-vulkan-beta-5254704-linux.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://developer.nvidia.com/vulkan-beta-5254704-linux
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0 64629    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download vulkan-beta-5254704-linux from any mirror
       For full logs, run 'nix log /nix/store/skghbsv8k5323fia20pjn3rp2c0i4v5a-vulkan-beta-5254704-linux.drv'.
```

### Additional context
The NVIDIA driver URL for the Vulkan beta developer driver seems to be incorrect. I tried using `https://developer.nvidia.com/vulkan-beta-5254704-linux` from `nvidia_x11/default.nix` in a web browser and the site actually returns a __404__ error. The actual download URL seems to have been changed to `https://developer.nvidia.com/downloads/vulkan-beta-5254704-linux`. Entering this URL into the web browser starts the download as well. 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2-zen1, NixOS, 23.05 (Stoat), 23.05pre440068.a518c771485`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixos-22.05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211413
