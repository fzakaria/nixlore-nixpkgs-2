From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 18:52:24 +0000
Message-ID: <213871.rc1110212110@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110198678@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110212110
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -1,16 +1,20 @@
> -{ stdenv, callPackage }:
> +{}:
>  let
> -  examples-shell = callPackage ./examples/shell.nix {};
> +  pkgs = import ../../../.. {};

To make sure the tests are only depending on the current reversion of the repository, and avoid injecting other possible ones! Does this make sense? :D If not, no problem! I'm going to remove this.
