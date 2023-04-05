From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Wed, 05 Apr 2023 18:48:28 +0000
Message-ID: <219778.rc1158894253@nixpkgs.nixlore.dev>
In-Reply-To: <219778.rc1153629069@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev> <219778.rc1153629069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1158894253
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -231,16 +232,17 @@ let
> [...]
> -        if cudaSupport then
> -          "sha256-n8wo+hD9ZYO1SsJKgyJzUmjRlsz45WT6tt5ZLleGvGY="
> -        else {
> -          x86_64-linux = "sha256-A0A18kxgGNGHNQ67ZPUzh3Yq2LEcRV7CqR9EfP80NQk=";
> -          aarch64-linux = "sha256-mU2jzuDu89jVmaG/M5bA3jSd7n7lDi+h8sdhs1z8p1A=";
> -          x86_64-darwin = "sha256-9nNTpetvjyipD/l8vKlregl1j/OnZKAcOCoZQeRBvts=";
> -          aarch64-darwin = "sha256-dOGUsdFImeOLcZ3VtgrNnd8A/HgIs/LYuH9GQV7A+78=";
> -        }.${stdenv.system} or (throw "unsupported system ${stdenv.system}");

On a second look, we are already specifying `meta.platforms` correctly

https://github.com/NixOS/nixpkgs/blob/37e8b04cc76a2af79994b2b4439bf67e00559082/pkgs/development/python-modules/jaxlib/bin.nix#L128

But for some reason ofborg is still trying to evaluate the derivation. I opened [a discussion on Discourse](https://discourse.nixos.org/t/ofborg-does-not-respect-meta-platforms/27019) to track.
