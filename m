From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sun, 14 Feb 2021 15:05:16 +0000
Message-ID: <113122.rc575821321@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r575821321
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -1,6 +1,7 @@
> -{ lib, stdenv
> +{ lib
>  , makeWrapper
> -, runCommand, wrapBintoolsWith, wrapCCWith
> +, pkgs
> +#, runCommand, wrapBintoolsWith, wrapCCWith

Hmm I wonder of getting rid of `pkgs` but using `callPackage` down below might help with some issues.

Then again, I have to think I would have made it us `callPackage` originally if I could. Not sure.
