From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Mon, 11 Jul 2022 17:12:40 +0000
Message-ID: <180889.rc918172141@nixpkgs.nixlore.dev>
In-Reply-To: <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r918172141
X-GitHub-Login: jonringer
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

not sure how I feel about passthru being after meta. Personally, i don't expect there to be anything after meta, has this changed?
