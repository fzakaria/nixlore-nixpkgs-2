From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Wed, 31 May 2023 10:57:10 +0000
Message-ID: <167249.c1569971471@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#issuecomment-1569971471
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ping me when you are ready for a review.

Hello @doronbehar,
you can take a look at whoogle-search package.

The whoogle-search **module** is probably not ready yet. I need to figure out how can I test the module in my NixOS testing VM. I forget how I was testing it before :).

What is the easiest way to test it?

I have currently this code in my `configuration.nix`:

```
{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    "/root/nixpkgs/nixos/modules/services/networking/whoogle-search.nix"
  ];
  services.whoogle-search.enable = true;
  ...
  # other stuff
}
```

```
$ nixos-rebuild build
building Nix...
building the system configuration...
error: attribute 'whoogle-search' missing

       at /root/nixpkgs/nixos/modules/services/networking/whoogle-search.nix:58:20:

           57|         if [ ! -d '${cfg.dataDir}/static' ]; then
           58|           cp -r '${pkgs.whoogle-search}/${pkgs.python3.sitePackages}/app/static_runtime' '${cfg.dataDir}/static'
             |                    ^
           59|         fi
(use '--show-trace' to show detailed location information)
```

The `/root/nixpkgs/` is my cloned repository (https://github.com/seberm/nixpkgs/tree/add-whoogle-search-pkg) which is checkouted to `add-whoogle-search-pkg` revision.

Thanks.
