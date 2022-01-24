From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Mon, 24 Jan 2022 08:49:42 +0000
Message-ID: <128014.c1019854853@nixpkgs.nixlore.dev>
In-Reply-To: <128014@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#issuecomment-1019854853
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be possible by replicating the structure and introducing your extra options:

```
{ config, pkgs, lib, ... }:
{
  options.networking.wireguard.interfaces = lib.mkOption {
     type = lib.types.submodule ({
       options = {
         peersAnnouncing = lib.mkOption ...;
         peers = lib.mkOption { ... };
     });
  };
}
```

The NixOS module system is smart and merges these as appropriate.
