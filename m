From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 21:18:00 +0000
Message-ID: <193492.rc986236831@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc986152450@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc986152450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r986236831
X-GitHub-Login: rnhmjoj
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

> Is this a situation where it fails at runtime?

Yes, try running the result with `qemu-arm -cpu arm1136`
