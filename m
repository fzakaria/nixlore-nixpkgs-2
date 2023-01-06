From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Fri, 06 Jan 2023 19:34:07 +0000
Message-ID: <208299.rc1063725159@nixpkgs.nixlore.dev>
In-Reply-To: <208299.rc1063471116@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev> <208299.rc1063471116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#discussion_r1063725159
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -75,9 +153,22 @@ let
>          };
>  
>          acl = mkOption {
> -          type = types.nullOr types.lines;
> +          type = with types; nullOr (oneOf [ lines (listOf (submodule aclOpts)) ]);

I'm not using any acls so I cannot tell but sounds fine to me
