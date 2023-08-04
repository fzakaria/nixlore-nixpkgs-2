From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Fri, 04 Aug 2023 19:33:13 +0000
Message-ID: <244566.rc1284781924@nixpkgs.nixlore.dev>
In-Reply-To: <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1284781924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    rev = "7ba45697e3586e0b6de231ed5db6d3e34cb37d82";
> +    hash = "sha256-sro49mh6c20HN1ZAHp5Ukzmn5IcniuLTa0w43S8ZVNw=";
> +    leaveDotGit = true; # needed by gradle scripts
> +  };
> +
> +  # build jar into fixed-output derivation (it is fetching JARs to include from the internet anyways, so it doesnt matter if its not that conform to our ideals)
> +  deps = stdenv.mkDerivation {
> +    pname = "${pname}-deps";

Do not template `pname`:


```suggestion
    pname = "minosoft-deps";
```
