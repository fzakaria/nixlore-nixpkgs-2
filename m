From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aplpy: fix with latest matplotlib
Date: Mon, 17 May 2021 19:48:11 +0000
Message-ID: <123379.rc633818379@nixpkgs.nixlore.dev>
In-Reply-To: <123379.rc633787507@nixpkgs.nixlore.dev>
References: <123379@nixpkgs.nixlore.dev> <123379.rc633787507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123379#discussion_r633818379
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -27,13 +27,24 @@ buildPythonPackage rec {
>      sha256 = "239f3d83635ca4251536aeb577df7c60df77fc4d658097b92094719739aec3f3";
>    };
>  
> -  patches = [ (fetchpatch {
> +  patches = [
> +    (fetchpatch {
>        # Can be removed in next release after 2.0.3

Yeah, it seems like they reworked all of their CI stuff between the latest release to pypi and this patch, so changes to those files needed to be skipped.
