From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 19:36:34 +0000
Message-ID: <193492.rc986152450@nixpkgs.nixlore.dev>
In-Reply-To: <193492.patch.10b75bee02bc@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.patch.10b75bee02bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r986152450
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -107,7 +111,7 @@ stdenv.mkDerivation rec {
>      "-DENABLE_SHARED=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
>      "-DHIGH_BIT_DEPTH=OFF"
>      "-DENABLE_HDR10_PLUS=ON"
> -  ] ++ [
> +    (mkFlag (isCross && stdenv.hostPlatform.isAarch) "CROSS_COMPILE_ARM")

This is odd, with the PR state without this additional x265 fix, x265 cross-compiles fine for armv6, and even cross-compiles fine on current unstable.

 - tested against staging: af1a8d7de6d6cb18ec614330b73150f17c17cf70
 - tested against unstable: 854fdc68881791812eddd33b2fed94b954979a8e

Is this a situation where it fails at runtime?

Notw: I do think that this change is likely desirable. I'm only testing in depth.
