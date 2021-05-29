From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Sat, 29 May 2021 20:58:00 +0000
Message-ID: <124888.rc641983577@nixpkgs.nixlore.dev>
In-Reply-To: <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r641983577
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -58,16 +58,26 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
>  
>    enableParallelBuilding = true;
>  
> +  patches = patches ++ (
> +    lib.optional (stdenv.isDarwin && stdenv.isAarch64)
> +      [

These square brackets are not needed:
`lib.optional True x = [ x ]`
`lib.optional True [ x ] = [ [ x ] ]`
`lib.optionals True [ x y ] = [ x y ]`
