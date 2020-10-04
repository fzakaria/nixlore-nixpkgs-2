From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --update nixos removes nixos-20.09 channel
Date: Sun, 04 Oct 2020 13:12:16 +0000
Message-ID: <99552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99552
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos-rebuild --upgrade removes one of my channels

**To Reproduce**
Steps to reproduce the behavior:
Adding a nixos-20.09 channel and then running nixos-rebuild --upgrade removes the channel.
```shell
#  nix-channel --remove nixos-20.09 ; nix-channel --add https://nixos.org/channels/nixos-20.09 nixos-20.09 ; nix-channel --update; nix-instantiate --find-file nixos-20.09 && nixos-rebuild --upgrade test --no-build-output
unpacking channels...
/root/.nix-defexpr/channels/nixos-20.09
unpacking channels...
building Nix...
building the system configuration...
error: file 'nixos-20.09' was not found in the Nix search path (add it using $NIX_PATH or -I), at /etc/nixos/common.nix:20:26
(use '--show-trace' to show detailed location information)

#  echo $NIX_PATH
/root/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels


#  nix-channel --list
nixos https://nixos.org/channels/nixos-20.03
nixos-20.09 https://nixos.org/channels/nixos-20.09
nixos-unstable https://nixos.org/channels/nixos-unstable
                                                                                                                                                                                                     
#  nix-instantiate --find-file nixos-20.09 
error: file 'nixos-20.09' was not found in the Nix search path (add it using $NIX_PATH or -I)

#  ls /root/.nix-defexpr/channels/ 
manifest.nix  nixos  nixos-unstable
```

The channel is still listed in nix-channel --list but is not available to nix.


**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 20.03.3087.b4db68ff563 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3087.b4db68ff563, nixos-unstable-21.03pre244932.84d74ae9c9c"`
 - channels(symphorien): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99552
