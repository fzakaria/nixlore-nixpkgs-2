From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Tue, 29 Nov 2022 00:45:13 +0000
Message-ID: <202629.rc1034190744@nixpkgs.nixlore.dev>
In-Reply-To: <202629.patch.113cea1b7476@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev> <202629.patch.113cea1b7476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#discussion_r1034190744
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -370,25 +370,23 @@ buildStdenv.mkDerivation ({
> [...]
> +    (enableFeature webrtcSupport "webrtc")
> +    (enableFeature crashreporterSupport "crashreporter")
> +    (enableFeature debugBuild "debug")
> +    (if debugBuild then "--enable-profiling" else "--enable-optimize" )
> +    # --enable-release adds -ffunction-sections & LTO that require a big amount of
> +    # RAM and the 32-bit memory space cannot handle that linking
> +    (enableFeature (!debugBuild && !stdenv.is32bit) "release")
> +    (enableFeature enableDebugSymbols "debug-symbols")]

I think that makes it visually clearer where the list ends.

```suggestion
    (enableFeature enableDebugSymbols "debug-symbols")
  ]
```
