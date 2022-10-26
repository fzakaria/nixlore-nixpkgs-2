From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Wed, 26 Oct 2022 00:06:04 +0000
Message-ID: <197639.rc1005081064@nixpkgs.nixlore.dev>
In-Reply-To: <197639.rc1004875369@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.rc1004875369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1005081064
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
> @@ -37,7 +38,9 @@ in {
>    inherit gnuradio;
>    inherit (gnuradio) python;
>  
> -  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
> +  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix {
> +    inherit darwin;

It is required to fix the following error:

```
       last 10 log lines:
       > 55 warnings generated.
       > 56 warnings generated.
       > 53 warnings generated.
       > 48 warnings generated.
       > [ 90%] Linking CXX shared library libgnuradio-osmosdr.dylib
       > ld: file not found: /System/Library/Frameworks/IOKit.framework/Versions/A/IOKit for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [lib/CMakeFiles/gnuradio-osmosdr.dir/build.make:508: lib/libgnuradio-osmosdr.0.2.0.0.dylib] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:418: lib/CMakeFiles/gnuradio-osmosdr.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/a6h8zf69cxzbdzv89y30i7gf5hs0p8ki-gr-osmosdr-0.2.3.drv'.
```
