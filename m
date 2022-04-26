From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Build from git instead of tarball to fix native compilation
Date: Tue, 26 Apr 2022 19:19:14 +0000
Message-ID: <170467.rc859064197@nixpkgs.nixlore.dev>
In-Reply-To: <170467.patch.54e795706d9f@nixpkgs.nixlore.dev>
References: <170467@nixpkgs.nixlore.dev> <170467.patch.54e795706d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170467#discussion_r859064197
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -59,8 +60,9 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
>  
>    patches = patches fetchpatch;
>  
> -  src = fetchurl {
> -    url = "mirror://gnu/emacs/${name}.tar.xz";
> +  src = fetchFromSavannah {
> +    repo = "emacs";
> +    rev = "28.1";

`version`, perhaps? Or `name`, not sure.
