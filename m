From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 09:10:11 +0000
Message-ID: <209870.rc1130689662@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130632243@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130632243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130689662
X-GitHub-Login: K900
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

It's not, unfortunately. The issue is that the 1 hour timeout for tests applies to the entire test closure, which is not a problem for big jobsets that build everything (including the test dependencies) as separate jobs, but becomes a problem for small jobsets like this one.
