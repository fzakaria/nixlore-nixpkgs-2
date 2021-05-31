From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Mon, 31 May 2021 18:06:50 +0000
Message-ID: <124888.rc642624474@nixpkgs.nixlore.dev>
In-Reply-To: <124888.rc641972554@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.rc641972554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r642624474
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -58,16 +58,26 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
> [...]
>    postPatch = lib.concatStringsSep "\n" [
>      (lib.optionalString srcRepo ''
>        rm -fr .git
>      '')
>  
>      # Reduce closure size by cleaning the environment of the emacs dumper
> -    ''
> +    (lib.optionalString ((stdenv.isDarwin && stdenv.isAarch64) == false) ''

double blunder, this really isn't needed, now removed.
