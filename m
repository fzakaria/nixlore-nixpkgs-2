From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Fix build for aarch64-darwin
Date: Fri, 22 Jul 2022 07:54:17 +0000
Message-ID: <182367.rc927390167@nixpkgs.nixlore.dev>
In-Reply-To: <182367.rc927068586@nixpkgs.nixlore.dev>
References: <182367@nixpkgs.nixlore.dev> <182367.rc927068586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182367#discussion_r927390167
X-GitHub-Login: tanshihaj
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

I've found it in forked repo: https://github.com/betajippity/oneTBB/commit/86f6dcdc17a8f5ef2382faaef860cfa5243984fe and in rejected PR to upstream: https://github.com/oneapi-src/oneTBB/pull/258. PR rejected since in new version of `tbb` it uses CMake instead of Make and CMake build doesn't have this issue. I can change patch URL either to forked  https://github.com/betajippity/oneTBB repo or to PR, I'm okay with both variants.
