From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Sat, 08 Jul 2023 07:01:17 +0000
Message-ID: <240808.rc1257106005@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335243@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1257106005
X-GitHub-Login: winterqt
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

He means that you can just use the default stdenv stages/`buildCommand`, no need to explicitly define a custom builder.
