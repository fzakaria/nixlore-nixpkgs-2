From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Mon, 02 May 2022 12:07:04 +0000
Message-ID: <171223.rc862790270@nixpkgs.nixlore.dev>
In-Reply-To: <171223.rc862787902@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev> <171223.rc862787902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#discussion_r862790270
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -40,6 +40,8 @@ let
>        dontInstall = true;
>  
>        postPatch = ''
> +        patchShebangs $out/util/crossgcc/buildgcc

The postPatch phase runs **after** the postFetch phase. So your change doesn't help when buildgcc is used during postFetch phase.
