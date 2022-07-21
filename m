From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Fix build for aarch64-darwin
Date: Thu, 21 Jul 2022 21:46:33 +0000
Message-ID: <182367.rc927127894@nixpkgs.nixlore.dev>
In-Reply-To: <182367.rc927068586@nixpkgs.nixlore.dev>
References: <182367@nixpkgs.nixlore.dev> <182367.rc927068586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182367#discussion_r927127894
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -36,6 +36,13 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/oneapi-src/oneTBB/pull/833/commits/c18342ba667d1f33f5e9a773aa86b091a9694b97.patch";
>        sha256 = "ZUExE3nsW80Z5GPWZnDNuDiHHaD1EF7qNl/G5M+Wcxg=";
>      })
> +
> +    # Fixes build for aarch64-darwin
> +    (fetchurl {
> +      name = "aarch64-darwin.patch";
> +      url = "https://github.com/oneapi-src/oneTBB/commit/86f6dcdc17a8f5ef2382faaef860cfa5243984fe.patch";

Are we able to find a more stable source for this? Someone must surely have opened a PR for it when they created it.
