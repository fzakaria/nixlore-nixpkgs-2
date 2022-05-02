From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Mon, 02 May 2022 12:31:45 +0000
Message-ID: <171223.rc862804670@nixpkgs.nixlore.dev>
In-Reply-To: <171223.rc862787902@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev> <171223.rc862787902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#discussion_r862804670
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -40,6 +40,8 @@ let
>        dontInstall = true;
>  
>        postPatch = ''
> +        patchShebangs $out/util/crossgcc/buildgcc

That's okay, its shebang doesn't need to be patched anymore (edit: for the `postFetch` stage), because it is now passed as an argument to the shell up above, on line 29.
