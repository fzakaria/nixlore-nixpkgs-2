From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 15:27:45 +0000
Message-ID: <164646.rc833404627@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833404627
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -140,148 +166,150 @@ buildStdenv.mkDerivation ({
> [...]
>    ++ lib.optional (!ltoSupport) "--with-clang-path=${llvmPackages.clang}/bin/clang"
>    # LTO is done using clang and lld on Linux.
> -  # Darwin needs to use the default linker as lld is not supported (yet?):
> -  #   https://bugzilla.mozilla.org/show_bug.cgi?id=1538724
> +  ++ lib.optionals ltoSupport [ "--enable-lto=cross" "--enable-linker=lld" ]
>    # elf-hack is broken when using clang+lld:
> -  #   https://bugzilla.mozilla.org/show_bug.cgi?id=1482204
> -  ++ lib.optional ltoSupport "--enable-lto=cross" # Cross-language LTO.

Could you keep the comment for `--enable-lto=cross`? The word `cross` caused some confusion in the previous PR.
