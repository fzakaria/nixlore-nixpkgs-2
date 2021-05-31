From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Mon, 31 May 2021 08:08:38 +0000
Message-ID: <124888.rc642298364@nixpkgs.nixlore.dev>
In-Reply-To: <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.patch.5efbcf8d7eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r642298364
X-GitHub-Login: thefloweringash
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

This CFLAG was added in #41181, but I can't find the exact reason why this was added. It is it something we still need or can we drop it on all platforms? This controls the availability macros, and since we build against the SDK corresponding to our minimum version, this flag should have no effect.

If we keep it, it should probably follow the SDK version on all platforms, like in #124571.
