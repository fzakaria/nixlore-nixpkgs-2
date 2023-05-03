From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Wed, 03 May 2023 19:00:52 +0000
Message-ID: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just updated into the latest `nixos-unstable` and I started having this issue where I would receive a blank screen after login in. When I checked the logs I found out that `journalctl` is full of this error:

```
ERROR MediaDevice media_device.cpp:483 /dev/media0[uvcvideo]: Failed to open media device at /dev/media0: No such file or directory
```

It generates 50k of their errors each second If I'm counting correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
I don't know yet. But this is my config: https://github.com/jankaifer/nixos/tree/908ee18b5bb7cfe29ec937e6595a0f0838464ca3

### Notify maintainers

@K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.git.1a411f23ba29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/persist/home/pearman/dev/jankaifer/nixos/modules/nixpkgs`

```

I'm using Framework Intel 12th gen

### Keywords
pipewire, wireplumber, gnome blank login

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229727
