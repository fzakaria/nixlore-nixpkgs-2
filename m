From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-sharp3: fixed build and removed broken flag.
Date: Sun, 12 Jul 2020 21:42:00 +0000
Message-ID: <92857.rc453366642@nixpkgs.nixlore.dev>
In-Reply-To: <92857.patch.f22f5fc52da2@nixpkgs.nixlore.dev>
References: <92857@nixpkgs.nixlore.dev> <92857.patch.f22f5fc52da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92857#discussion_r453366642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk-sharp/3.0.nix b/pkgs/development/libraries/gtk-sharp/3.0.nix
> @@ -14,29 +18,31 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation {
> -  name = "gtk-sharp-2.99.3";
> +stdenv.mkDerivation rec {
> +  pname = "gtk-sharp";
> +  version = "2.99.3";
> +  name = "${pname}-${version}";

This is redundant, `mkDerivation` does this by default.
