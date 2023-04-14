From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 13:03:28 +0000
Message-ID: <226141.rc1166810627@nixpkgs.nixlore.dev>
In-Reply-To: <226141.rc1166779461@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.rc1166779461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1166810627
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -112,38 +113,67 @@ let
> [...]
>          example = "read";
>        };
> -
>      };
>    };
> 
> -  siteOpts = { config, lib, name, ... }:
> +  # Lite re-implementation of mkRenamedOptionModule and doRename so that we can show the full path

The Problem I see, is that afaik `mkRenamedOptionModule` (or `doRename` for that matter) can't access the parents path. That's why I had to hardcode this prefix (and only for the resulting messages) in (current version) line 128 and 131.

The only option I can come up with, is to create separate `doRenamePrefixed`, `mkRenamedOptionModule`, `mkRemovedOptionModule` functions :thinking:
