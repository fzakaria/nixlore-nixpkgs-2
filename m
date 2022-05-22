From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Sun, 22 May 2022 19:45:39 +0000
Message-ID: <173184.rc878916935@nixpkgs.nixlore.dev>
In-Reply-To: <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
References: <173184@nixpkgs.nixlore.dev> <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184#discussion_r878916935
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -55,12 +55,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchFromGitLab {
> -    owner = "inkscape";
> -    repo = "inkscape";
> -    rev = "dc2aedaf03f19bd890529a9e4720a02465fa1b6c";
> -    sha256 = "sha256-h10E33THDM2Ci4uQ+7/KEmmnm6orAeV8seKa3IYPCGc=";
> -    fetchSubmodules = true;
> +  src = fetchzip {

`src = fetchurl {…}` is much more common than `src = fetchzip {…}`. The manual [explains](https://nixos.org/manual/nixpkgs/stable/#fetchurl) the difference but not which to prefer. It seems to me that storing the source compressed (`fetchurl`) generally makes more sense than uncompressed (`fetchzip`)?
