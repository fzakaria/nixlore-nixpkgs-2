From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 09:08:07 +0000
Message-ID: <209870.rc1130686320@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130632243@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130632243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130686320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
> @@ -22,7 +22,7 @@ in
>            };
>            timeout = lib.mkOption {
>              type = types.nullOr types.int;
> -            default = 3600;  # 1 hour
> +            default = null; # NOTE: null values are filtered out by `meta`.

@vcunat told me to add this in order to get Hydra working again: https://github.com/NixOS/nixpkgs/pull/209870

But I'll try dropping it to see if the underlying/unrelated issue has been fixed.
