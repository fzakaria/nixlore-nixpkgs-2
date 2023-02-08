From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 01:07:03 +0000
Message-ID: <215211.rc1099508850@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099486965@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099486965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099508850
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> -    pcre
> -    libepoxy
> -    at-spi2-core
> -    dbus
> +    pcre2
>      icu
>      libsignal-protocol-c
> -    librsvg

In general, I don't think we should be removing dependencies unless we can either [explain why they were added](https://en.wikipedia.org/wiki/G._K._Chesterton#Chesterton's_fence), and why that reasoning no longer applies, or why they're obviously not required and never have been.  Otherwise we risk runtime regressions.
