From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Sat, 25 Jun 2022 16:06:20 +0000
Message-ID: <178171.rc906699060@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc903701940@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc903701940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r906699060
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

im working on this in my branch [qt6-631-debug-qtwebengine](https://github.com/milahu/nixpkgs/tree/qt6-631-debug-qtwebengine)

the main build process is ninja
so currently im exploring [ninja-tokenpool](https://github.com/ninja-build/ninja/issues/1139#issuecomment-461750356) (implements jobclient + jobserver)
to limit the job count across multiple ninja processes

todo: add jobclients to python and node builders in qtwebengine

* [src/3rdparty/chromium/third_party/blink/renderer/bindings/scripts/bind_gen/task_queue.py](https://github.com/qt/qtwebengine-chromium/blob/185dfeb21f478a8503f424570eff01177a46721b/chromium/third_party/blink/renderer/bindings/scripts/bind_gen/task_queue.py#L32)
* [src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup-plugin-terser/rollup-plugin-terser.js](https://github.com/qt/qtwebengine-chromium/blob/185dfeb21f478a8503f424570eff01177a46721b/chromium/third_party/devtools-frontend/src/node_modules/rollup-plugin-terser/rollup-plugin-terser.js#L23)

by default, these builders use all cpu cores
