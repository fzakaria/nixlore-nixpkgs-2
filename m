From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poco: propagate dependencies imported by CMake scripts
Date: Fri, 17 Sep 2021 21:50:16 +0000
Message-ID: <98186.rc711369325@nixpkgs.nixlore.dev>
In-Reply-To: <98186.patch.2122017a114e@nixpkgs.nixlore.dev>
References: <98186@nixpkgs.nixlore.dev> <98186.patch.2122017a114e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98186#discussion_r711369325
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
> @@ -10,9 +10,31 @@ stdenv.mkDerivation rec {
>      sha256 = "1jilzh0h6ik5lr167nax7q6nrpzxl99p11pkl202ig06pgh32nbz";
>    };
>  
> +  patches = [
> +    # Use GNUInstallDirs (https://github.com/pocoproject/poco/pull/3105)
> +    (fetchpatch {
> +      name = "ure-gnuinstalldirs.patch";

`ure` ;)
