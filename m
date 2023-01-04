From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Wed, 04 Jan 2023 01:58:23 +0000
Message-ID: <207359.rc1061083078@nixpkgs.nixlore.dev>
In-Reply-To: <207359.rc1059642337@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.rc1059642337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1061083078
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/bim/default.nix b/pkgs/development/octave-modules/bim/default.nix
> @@ -9,9 +9,11 @@ buildOctavePackage rec {
>    pname = "bim";
>    version = "1.1.6";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-pv64swrPlgopBlubpAlfoD9KJlOSgF9wdbgdHHTcr9c=";
> +  src = fetchFromGitHub {

It actually makes things easier to switch to GitHub, as the script handles that more readily than fetchurl from SourceForge.

The original hosting sites no longer have the tags for the newer versions, because development moved to GitHub, so the only way to get newer versions (and the older ones) is from the new upstream repository locations now.
