From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Fri, 31 Mar 2023 14:52:05 +0000
Message-ID: <219778.rc1154576676@nixpkgs.nixlore.dev>
In-Reply-To: <219778.rc1153629069@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev> <219778.rc1153629069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1154576676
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

Ah @uri-canva you are correct: ofborg is failing https://gist.github.com/GrahamcOfBorg/819dce99401b0659eb259dd2e6d6e752

Any objections to marking aarch64-linux as broken? Or perhaps removing it from `meta.platforms`?
