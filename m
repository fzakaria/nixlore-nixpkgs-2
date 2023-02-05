From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Sun, 05 Feb 2023 01:42:01 +0000
Message-ID: <213871.rc1096609122@nixpkgs.nixlore.dev>
In-Reply-To: <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1096609122
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -1,9 +1,13 @@
> -{ stdenv, callPackage }:
> +{}:
>  let
> -  examples-shell = callPackage ./examples/shell.nix {};
> -  examples-shell-with-emulator = callPackage ./examples/shell-with-emulator.nix {};
> +  pkgs = import ../../../.. {
> +    config.allowUnfree = true;

I don't think this is ok
