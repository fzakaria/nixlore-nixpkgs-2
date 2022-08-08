From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Mon, 08 Aug 2022 22:53:31 +0000
Message-ID: <185714.rc940730557@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc940687700@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc940687700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r940730557
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -93,6 +107,14 @@ stdenv.mkDerivation rec {
>        src = ./fdo-backend-path.patch;
>        wpebackend_fdo = libwpe-fdo;
>      })
> +  ] ++ [
> +    # https://bugs.webkit.org/show_bug.cgi?id=232934
> +    ./fix-build-without-opengl-or-es.patch

The patch on Bugzilla is outdated, I ~rewrote it following the same idea~ fetched a newer patch from Yocto.
