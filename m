From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.0 -> 15.6.1
Date: Thu, 01 Dec 2022 15:09:52 +0000
Message-ID: <203868.c1333912421@nixpkgs.nixlore.dev>
In-Reply-To: <203868@nixpkgs.nixlore.dev>
References: <203868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203868#issuecomment-1333912421
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunate we cannot directly backport this to 22.05 :/

Why not?  I'm currently running this in 22.05 by setting `services.gitlab.packages` to this commit version.

```nix
{ config, pkgs, ... }:

let

  unstableTarball = fetchTarball https://github.com/NixOS/nixpkgs/archive/4ac49afb5bbdf7f46df83a4cc775df68cc903ca6.tar.gz;

in {

  nixpkgs.config.packageOverrides = pkgs: {
    unstable = import unstableTarball {
      inherit (config.nixpkgs) config;
    };
  };

  services.gitlab.packages = {
    inherit (pkgs.unstable) gitlab gitaly gitlab-shell gitlab-workhorse pages;
  };

}
```
