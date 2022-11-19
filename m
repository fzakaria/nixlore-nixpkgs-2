From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Sat, 19 Nov 2022 21:49:10 +0000
Message-ID: <201971.rc1027147524@nixpkgs.nixlore.dev>
In-Reply-To: <201971.patch.7fa49a7ccb49@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev> <201971.patch.7fa49a7ccb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#discussion_r1027147524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sony-headphones-client/default.nix b/pkgs/applications/audio/sony-headphones-client/default.nix
> @@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace Constants.h \
>        --replace "UNKNOWN = -1" "// UNKNOWN removed since it doesn't fit in char"
> +      --replace "OUT_OF_RANGE = -1" "// OUT_OF_RANGE removed since it doesn't fit in char"

The previous line is missing a trailing backslash.
