From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Sat, 08 Jul 2023 07:05:05 +0000
Message-ID: <240808.rc1257108617@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335243@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1257108617
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, name ? "fetchpijul"
> +}:
> +if change != null && state != null then
> +  throw "Only one of change or state can be set"
> +else
> +  stdenvNoCC.mkDerivation {
> +    inherit name;
> +    builder = ./builder.sh;

I see, so I suspected correctly. Is there any benefit for doing that? I wanted to stay as consistent with the fetchers we already have as I can, but maybe that's not the consensus.
