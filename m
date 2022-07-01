From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Fri, 01 Jul 2022 14:52:48 +0000
Message-ID: <178171.rc912033266@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc903701940@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc903701940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r912033266
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -227,6 +216,45 @@ qtModule rec {
> [...]
> +        $ninjaFlags "''${ninjaFlagsArray[@]}"
> +    )
> +
> +    # honor NIX_BUILD_CORES in recursive ninja calls
> +    export NINJAFLAGS="''${flagsArray[@]}"
> +    echo "preConfigure: setting NINJAFLAGS: $NINJAFLAGS"
> +  '';
> +  */

status update:
i have added jobclient to

```
src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup-plugin-terser/rollup-plugin-terser.js
src/3rdparty/chromium/third_party/blink/renderer/bindings/scripts/bind_gen/task_queue.py
src/3rdparty/chromium/mojo/public/tools/mojom/mojom_parser.py
src/3rdparty/gn/src/util/worker_pool.cc
```

this is mostly working ...
in rare cases, the workers dont release their tokens back to the jobserver
which results in underloading, for example load is 20 when it should be 32

i hope to fix/workaround this in the next ~2 days
but feel free to merge this PR as is
