From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: impossible to disable the `rename.nix` module
Date: Mon, 24 Jul 2023 23:33:27 +0000
Message-ID: <245265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245265
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-instantiate -E '(import <nixpkgs/nixos> {
>   configuration = { imports = [ <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix> ];
>   disabledModules = [ "rename.nix" ]; };
> }).config.system.build'
error: evaluation aborted with the following error message: 'cannot find attribute `environment.checkConfigurationOptions''
```
The reason for this seems to be that some effects of `rename.nix` (probably to do with the inline `mk*Module`s) are not reversed by `disabledModules`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245265
