From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 22:04:06 +0000
Message-ID: <213871.rc1110407267@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110217376@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110217376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110407267
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -1,9 +1,11 @@
> [...]
> -  examples-shell-with-emulator = callPackage ./examples/shell-with-emulator.nix {};
> +  pkgs = import ../../../.. {};
> +
> +  examples-shell = pkgs.callPackage ./examples/shell.nix {};
> +  examples-shell-with-emulator = pkgs.callPackage ./examples/shell-with-emulator.nix {};
>  in
> -stdenv.mkDerivation {
> +pkgs.stdenv.mkDerivation {

@Artturin thank you so much. With your help it's working now. check it in [70fcbcd](https://github.com/NixOS/nixpkgs/pull/213871/commits/70fcbcdb2573d0abe95c98fdcbec8cbfa774eabb). Let me know if I need to change anything.
