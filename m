From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 17:24:31 +0000
Message-ID: <212328.rc1085654001@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085654001
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +
> +  ## TODO: add more builds and possibly better cross-compiling
> +  buildPhase = ''
> +    cd $out/lib/flutter/$runtimeMode
> +    export TERM=dumb
> +
> +    echo "Building flatc"
> +    ninja flatc -j$NIX_BUILD_CORES

the build system ignores $NIX_BUILD_CORES
this will cause problems on build servers, usually OOM
and random "internal compiler error: Segmentation fault"
this can be hard to fix, but should at least be mentioned in a comment

also, the `flutter-engine-${runtimeMode}` expression should have

```nix
{
  requiredSystemFeatures = [ "big-parallel" ];

  meta = with lib; {
    # This build takes a long time; particularly on slow architectures
    # 5 minutes on 128x3.6GHz -> maybe 4 hours on 4x2.4GHz
    timeout = 8 * 3600;
  };
```
