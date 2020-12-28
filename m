From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Mon, 28 Dec 2020 21:59:35 +0000
Message-ID: <107505.c751877164@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#issuecomment-751877164
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I just pushed some fixups (for example I used the deprecated `types.string`, which was replaced with `types.str` now).
Unfortunately, I fail to build a testing VM with lotide and hitide:

I tried to use nixos-shell with:

```
{ config, pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  services.lotide = {
    enable = true;
    databaseUrl = "postgresql://user@passwort@localhost:5432/lotidedb";
    hostUrlActivityPub = "https://lotide.example.com";
    hostUrlAPI = "https://lotide.example.com/api";
    apubProxyRewrites = true;
    allowForwarded = true;
  };

  services.hitide = {
    enable = true;
    backendHost = "localhost"; # default
      port = 4333; # default
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "lotide.example.com" = {
        locations."/".proxyPass = "http://localhost:${builtins.toString config.services.hitide.port}";
      };
    };
  };

  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_12;
    dataDir = "/var/db-lotide";

    initialScript = pkgs.writeText "psql-init" ''
      CREATE USER user PASSWORD 'password' LOGIN;
    CREATE DATABASE lotidedb WITH OWNER user;
    '';
  };
}
```

Edit: It errors with "expected set, got list" or something like that. But I do not know why.
