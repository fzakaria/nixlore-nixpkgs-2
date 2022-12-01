From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Thu, 01 Dec 2022 00:30:31 +0000
Message-ID: <202629.rc1036578979@nixpkgs.nixlore.dev>
In-Reply-To: <202629.rc1034401788@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev> <202629.rc1034401788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#discussion_r1036578979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -370,25 +370,23 @@ buildStdenv.mkDerivation ({
> [...]
> -
> -  ++ (if debugBuild then [ "--enable-debug" "--enable-profiling" ]
> -                    else [ "--disable-debug" "--enable-optimize" ])
> -  # --enable-release adds -ffunction-sections & LTO that require a big amount of
> -  # RAM and the 32-bit memory space cannot handle that linking
> -  ++ flag (!debugBuild && !stdenv.is32bit) "release"
> -  ++ flag enableDebugSymbols "debug-symbols"
> +  ++ lib.optional (lib.versionAtLeast version "100") [(enableFeature sndioSupport "sndio")]

Done
