From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sat, 07 Nov 2020 10:31:36 +0000
Message-ID: <98915.rc519162719@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r519162719
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
> @@ -56,4 +57,9 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3;
>      platforms = platforms.all;
>    };
> -}
> +} // stdenv.lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +  # python-config from build Python gives incorrect values when cross-compiling.

Is this likely to occur more often? If so, it should probably be part of a hook.
