From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 22:07:28 +0000
Message-ID: <146784.rc753719733@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753719733
X-GitHub-Login: das-g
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

For those familiar with LTO (which I'm not), does the comment "Cross-language LTO." add any information, or would they know that already from the code `--enable-lto=cross`?
