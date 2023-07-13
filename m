From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Thu, 13 Jul 2023 01:51:20 +0000
Message-ID: <240808.rc1261886821@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335243@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1261886821
X-GitHub-Login: eclairevoyant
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

The trend is to stick with standard stages rather than using custom builders (e.g. #237856, #238764) which ultimately reduces complexity/maintenance cost. Please remove the custom builder.
