From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.26.06 -> 6.26.08
Date: Wed, 09 Nov 2022 20:04:51 +0000
Message-ID: <200412.rc1018364995@nixpkgs.nixlore.dev>
In-Reply-To: <200412.rc1018329556@nixpkgs.nixlore.dev>
References: <200412@nixpkgs.nixlore.dev> <200412.rc1018329556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200412#discussion_r1018364995
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -125,6 +127,8 @@ stdenv.mkDerivation rec {
>      # Eliminate impure reference to /System/Library/PrivateFrameworks
>      substituteInPlace core/CMakeLists.txt \
>        --replace "-F/System/Library/PrivateFrameworks" ""
> +  '' + lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''

Done.
