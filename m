From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Tue, 12 Jul 2022 01:23:06 +0000
Message-ID: <180889.rc918468125@nixpkgs.nixlore.dev>
In-Reply-To: <180889.rc918172141@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.rc918172141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r918468125
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -54,13 +59,12 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = [ ];
> -    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.all;
>    };
> -}
> +
> +  passthru.tests = nixVersions;

To be honest I don't know. I found both ways in a cursory look.
I believe that both are a bit "meta" in the sense they do not trigger rebuilds.
I will revert this.
