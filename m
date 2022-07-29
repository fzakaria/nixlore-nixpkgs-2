From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoom-us renders a black screen on Wayland
Date: Fri, 29 Jul 2022 12:47:12 +0000
Message-ID: <183657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183657
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wayland, `zoom-us` shows a black screen without any graphical output, likely related to #159267 where Electron uses a wrong GL renderer.

Unfortunately, it seems that the `--use-gl` flag is ignored. Any suggestions for a fix, or will we have to wait until Zoom adopts newer versions of Electron?

## Steps to reproduce

1. Use Wayland
2. Install `nix run nixpkgs#zoom-us`

## Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.05 (Quokka), 22.05.2019.d9536b9b1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.05"`
 - channels(jens): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183657
