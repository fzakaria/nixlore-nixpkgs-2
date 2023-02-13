From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.grc error regarding cat
Date: Mon, 13 Feb 2023 09:05:55 +0000
Message-ID: <208597.c1427579734@nixpkgs.nixlore.dev>
In-Reply-To: <208597@nixpkgs.nixlore.dev>
References: <208597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208597#issuecomment-1427579734
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a general tip, at the beginning of your `configuration.nix` add the following:

```
{ config, pkgs, lib, ... }:

let
  unstableTarball = fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
 in {
  imports = [
    ./hardware-configuration.nix
  ];
  nixpkgs.config = {
    packageOverrides = pkgs: {
      unstable = import unstableTarball { config = config.nixpkgs.config; };
    };
  };
```

and then you can prefix every package with `unstable.` that you want from unstable. In this case, you could have added `unstable.fishPlugins.grc` to `environment.systemPackages = with pkgs; [`
