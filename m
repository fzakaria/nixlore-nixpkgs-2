From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix for darwin's aarch64 codesigning issue
Date: Tue, 15 Jun 2021 14:39:37 +0000
Message-ID: <124888.rc651859490@nixpkgs.nixlore.dev>
In-Reply-To: <124888.rc650409126@nixpkgs.nixlore.dev>
References: <124888@nixpkgs.nixlore.dev> <124888.rc650409126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124888#discussion_r651859490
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
> -  CFLAGS = "-DMAC_OS_X_VERSION_MAX_ALLOWED=101200";

nvm I see that you approved!
