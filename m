From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Mon, 31 May 2021 17:55:40 +0000
Message-ID: <124888.rc642621077@nixpkgs.nixlore.dev>
In-Reply-To: <124888.rc642298364@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.rc642298364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r642621077
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -46,10 +46,10 @@ assert withXwidgets -> withGTK3 && webkitgtk != null;
>  let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
>    NATIVE_FULL_AOT = "1";
>    LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
> -} // lib.optionalAttrs stdenv.isDarwin {
> +} // lib.optionalAttrs (stdenv.isDarwin && !stdenv.isAarch64) {

Good catch, I build it with `nix-build -E 'with import <nixpkgs> { localSystem = "x86_64-darwin"; }; (import ./default.nix { localSystem = "x86_64-darwin"; }).emacs' -o result` and the binary (.App bundle) ran perfectly fine. Now removed for both platforms.
