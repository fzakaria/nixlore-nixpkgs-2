From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Don't use apply for $PATH
Date: Fri, 19 Jun 2020 11:21:13 +0000
Message-ID: <91092.c646582470@nixpkgs.nixlore.dev>
In-Reply-To: <91092@nixpkgs.nixlore.dev>
References: <91092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91092#issuecomment-646582470
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ config, lib, ... }: with lib; {
  config = {
    warnings = mapAttrsToList (n: v: "${n}.service needs ${if isList v.path then concatStringsSep ", " v.path else v.path}") config.systemd.services;
  };
}
```

This will either print the colon-separated $PATH or a list of packages (depending on whether you applied this PR).
