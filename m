From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 13:36:49 +0000
Message-ID: <250885.rc1307437226@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306889523@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306889523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1307437226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -93,4 +93,6 @@ with pkgs;
>    };
>  
>    pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
> +
> +  nixpkgsCheckByName = callPackage ./nixpkgs-check-by-name { };

It's not strictly hidden, you can build it using `nix-build -A tests.nixpkgsCheckByName`. But it's not meant to be installed by users or to be stable, so I don't think it should be in the main package set. In particular also, `tests` is not being recursed into by `nix search`/`nix-env`/search.nixos.org (`tests.recurseForDerivations` is not set), so it doesn't show up in searches.

Changing the attribute to `nixpkgs-check-by-name` though sounds okay (now done).
