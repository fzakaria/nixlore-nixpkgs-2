From: "ajeetdsouza" <ajeetdsouza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: SSL peer certificate or SSH remote key was not OK (60)
Date: Tue, 30 Nov 2021 08:56:52 +0000
Message-ID: <147992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147992
X-GitHub-Login: ajeetdsouza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A fresh install of Nix on macOS causes problems when trying to download packages. The issue is very likely caused by the corporate proxy on my laptop, but I can't disable it. Is there any way I can install Nix regardless?
```
~~> Setting up the default profile
installing 'nix-2.4'
building '/nix/store/0z4wmgsva2bv18ai7wz1gg311h8j32nv-user-environment.drv'...
installing 'nss-cacert-3.66'
building '/nix/store/sfq4nhk3my358wizgsylmqpgjbcq08x6-user-environment.drv'...
warning: error: unable to download 'https://nixos.org/channels/nixpkgs-unstable': SSL peer certificate or SSH remote key was not OK (60); retrying in 343 ms
warning: error: unable to download 'https://nixos.org/channels/nixpkgs-unstable': SSL peer certificate or SSH remote key was not OK (60); retrying in 628 ms
warning: error: unable to download 'https://nixos.org/channels/nixpkgs-unstable': SSL peer certificate or SSH remote key was not OK (60); retrying in 1221 ms
warning: error: unable to download 'https://nixos.org/channels/nixpkgs-unstable': SSL peer certificate or SSH remote key was not OK (60); retrying in 2117 ms
error: unable to download 'https://nixos.org/channels/nixpkgs-unstable': SSL peer certificate or SSH remote key was not OK (60)
```
### Steps To Reproduce
Steps to reproduce the behavior:
```sh
curl -L https://nixos.org/nix/install | sh
```
### Metadata

I can't run this because Nix didn't install correctly:
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147992
