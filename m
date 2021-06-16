From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken package blockbook blocks building options docs via its service module
Date: Wed, 16 Jun 2021 06:03:54 +0000
Message-ID: <127042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127042
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It does currently seem to be impossible to build custom documentation with the `pkgs.nixosOptionsDoc` function without disabling the `blockbook` NixOS module (as its package is currently broken https://github.com/NixOS/nixpkgs/pull/123374  https://github.com/NixOS/nixpkgs/issues/122215).
I don't know why it works in `release.nix` for the overall NixOS distribution, but when building my own with the minimal example code that is displayed in the following, it fails if i don't disable the blockbook service module.

I have seen that @samueldr [also disables this](https://github.com/NixOS/mobile-nixos/blob/3baf77089e7793f9322d7b28710f43ed5f8b886d/doc/_support/options/default.nix#L25-L39) in the `mobile-nixos` expression that generates documentation in that repo.

**To Reproduce**

Custom example NixOS Module:
```nix
{ config, pkgs, lib, ... }:

let
  cfg = config.installHello;
in
{
  options = {
    installHello.enable = lib.mkEnableOption "Some way to install GNU hello";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.hello ];
  };
}
```
The following nix expression builds the options list in JSON.
It fails if the `disabledModules` part is removed.
```nix
let
  pkgs = import <nixpkgs> { };

  eval = import <nixpkgs/nixos/lib/eval-config.nix> {
    system = builtins.currentSystem;
    modules = [
      {
        # got this from https://github.com/NixOS/mobile-nixos/blob/3baf77089e7793f9322d7b28710f43ed5f8b886d/doc/_support/options/default.nix#L25-L39
        disabledModules = [
          <nixpkgs/nixos/modules/services/networking/blockbook-frontend.nix>
        ];
      }
    ];
    extraModules = [ ./my-module.nix ];
  };

  optionsDoc = pkgs.nixosOptionsDoc { options = eval.options; };
in
  optionsDoc.optionsJSON
```
without that `disabledModules` line, the following error occurs:
```
$ nix-build options.nix
error: Package ‘blockbook-0.3.4’ in /nix/store/zqnsghhc12321212h5hvsrvclc4g8aci-nixos-21.05.650.eaba7870ffc/nixos/pkgs/servers/blockbook/default.nix:63 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
**Expected behavior**

The whole nix expression should work as documented without the `disabledModules` part.

**Notify maintainers**

@mmahut @1000101

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.20210613.f822238 (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"home-manager-21.05, nixos-21.05.650.eaba7870ffc, nixos-unstable-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127042
