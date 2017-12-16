From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild using Nix 1.12pre fails to build VM of NixOS with Nix 1.11
Date: Sat, 16 Dec 2017 19:49:55 +0000
Message-ID: <191126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191126
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know all conditions for reproduction of this issue, but I was on NixOS with `nix.package = pkgs.nixUnstable` (Nix version 1.12pre5810_5d5b931f) and I tried to build a VM with this `configuration.nix`:
```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    solvespace
  ];
}
```
 from the release-17.09 branch of Nixpkgs (currently at de47cbb25770dcbb0847e9155c2c862bd2d48353) using:
```
nixos-rebuild build-vm -I nixpkgs=/path/to/nixpkgs-17.09 -I nixos-config=/path/to/configuration.nix
```
and it failed with this log: https://gist.github.com/orivej/7089ebe6947f88d82546bff5111d5845#file-nixos-rebuild-log

I have repeated `nixos-rebuild build-vm` under [fptrace](https://github.com/orivej/fptrace) which captured the following processes: https://gist.github.com/orivej/7089ebe6947f88d82546bff5111d5845 . Note how [`nix-store`](https://gist.github.com/orivej/7089ebe6947f88d82546bff5111d5845#file-7-9-nix-store) from Nix 1.11.15 runs [`build-remote`](https://gist.github.com/orivej/7089ebe6947f88d82546bff5111d5845#file-9-12-build-remote) from Nix 1.12pre. The latter exits after printing:
```
@nix {"action":"msg","level":0,"msg":"\u001b[31;1merror:\u001b[0m called without required arguments\nTry 'build-remote --help' for more information."}
```

I have also tried updating Nix in the release branch to 1.11.16, this did not help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191126
