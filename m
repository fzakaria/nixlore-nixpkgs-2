From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sun, 21 Nov 2021 04:07:18 +0000
Message-ID: <146784.rc753744095@nixpkgs.nixlore.dev>
In-Reply-To: <146784.rc753719733@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.rc753719733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753744095
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -273,7 +275,7 @@ buildStdenv.mkDerivation ({
>    #   https://bugzilla.mozilla.org/show_bug.cgi?id=1538724
>    # elf-hack is broken when using clang+lld:
>    #   https://bugzilla.mozilla.org/show_bug.cgi?id=1482204
> -  ++ lib.optional ltoSupport "--enable-lto"
> +  ++ lib.optional ltoSupport "--enable-lto=cross" # Cross-language LTO.

This option is parsed by mozconfig, I think it's not a common phrasing about LTO. At least I've never seen `lto=cross` anywhere else, and I learn its meaning after grepping firefox source tarball.
