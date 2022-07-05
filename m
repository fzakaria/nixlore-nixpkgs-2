From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 05 Jul 2022 08:09:48 +0000
Message-ID: <178171.rc913510067@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc903701940@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc903701940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913510067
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

@kevincox 

> I tried building e206f8755a457b84cdc44dd43b0d6d3518181334 and it has stalled out as well

same here : (

with [qt6-631-debug-qtwebengine-2](https://github.com/milahu/nixpkgs/tree/qt6-631-debug-qtwebengine-2) i see that the javascript workers are blocking ...

```
 load  Load  rss  time spr cpr proc
 20.0  18.1 9869   471 123   2 bash 1: bash -e /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh # {'cwd': '/build/qtwebengine-everywhere-src-6.3.1/build', 'exe': '/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash'}
 20.0  18.1 9863   425 121   1   ninja 13856: ninja -j32 -l32 --tokenpool-master # {'exe': '/nix/store/k38101zidsncnv0qvcia82n1nmvkb57a-ninja-tokenpool-unstable-2022-02-13/bin/ninja'}
 20.0  18.1 9858   378 120  40     ninja 17319: ninja -C /build/qtwebengine-everywhere-src-6.3.1/build/src/core/Release/x86_64 QtWebEngineCore # {'cwd': '/build/qtwebengine-everywhere-src-6.3.1/build/src/core/Release/x86_64', 'exe': '/nix/store/k38101zidsncnv0qvcia82n1nmvkb57a-ninja-tokenpool-unstable-2022-02-13/bin/ninja'}
  1.0   1.1  956   229   2   1       python3 31547: python3 ../../../../../src/3rdparty/chromium/third_party/blink/renderer/bindings/scripts/generate_bindings.py --web_idl_database gen/third_party/blink/renderer/bindings/web_idl_database.pickle --root_src_dir ../../../../../src/3rdparty/chromium/ --root_gen_dir gen --output_reldir core=third_party/blink/renderer/bindings/core/v8/ --output_reldir modules=third_party/blink/renderer/bindings/modules/v8/ --format_generated_files enumeration callback_function callback_interface dictionary interface namespace typedef union # {'exe': '/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10'}
  1.0   1.0  790   228   1   0         python3 31861: python3 ../../../../../src/3rdparty/chromium/third_party/blink/renderer/bindings/scripts/generate_bindings.py --web_idl_database gen/third_party/blink/renderer/bindings/web_idl_database.pickle --root_src_dir ../../../../../src/3rdparty/chromium/ --root_gen_dir gen --output_reldir core=third_party/blink/renderer/bindings/core/v8/ --output_reldir modules=third_party/blink/renderer/bindings/modules/v8/ --format_generated_files enumeration callback_function callback_interface dictionary interface namespace typedef union # {'exe': '/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10'}
  0.0   0.0  132   225   3   1       python3 32929: python3 ../../../../../src/3rdparty/chromium/third_party/node/node.py ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --silent --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/entrypoints/formatter_worker/FormatterActions.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/entrypoints/formatter_worker/FormatterActions.js --configDCHECK # {'exe': '/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10'}
  0.0   0.0  122   224   2   1         node 32930: node ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/entrypoints/formatter_worker/FormatterActions.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/entrypoints/formatter_worker/FormatterActions.js --configDCHECK # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
  0.0   0.0   25   224   1   0           node 32995: node /build/qtwebengine-everywhere-src-6.3.1/src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/jest-worker/build/workers/processChild.js # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
  0.0   0.0  149   223   3   1       python3 33114: python3 ../../../../../src/3rdparty/chromium/third_party/node/node.py ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --silent --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/core/platform/platform.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/core/platform/platform.js --configDCHECK # {'exe': '/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10'}
  0.0   0.0  139   223   2   1         node 33136: node ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/core/platform/platform.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/core/platform/platform.js --configDCHECK # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
  0.0   0.0   25   223   1   0           node 33512: node /build/qtwebengine-everywhere-src-6.3.1/src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/jest-worker/build/workers/processChild.js # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
  0.0   0.0  136   223   3   1       python3 33246: python3 ../../../../../src/3rdparty/chromium/third_party/node/node.py ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --silent --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/models/heap_snapshot_model/heap_snapshot_model.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/models/heap_snapshot_model/heap_snapshot_model.js --configDCHECK # {'exe': '/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10'}
  0.0   0.0  126   223   2   1         node 33267: node ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/rollup/dist/bin/rollup --config ../../../../../src/3rdparty/chromium/third_party/devtools-frontend/src/scripts/build/rollup.config.js --input gen/third_party/devtools-frontend/src/front_end/models/heap_snapshot_model/heap_snapshot_model.prebundle.js --file gen/third_party/devtools-frontend/src/front_end/models/heap_snapshot_model/heap_snapshot_model.js --configDCHECK # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
  0.0   0.0   25   222   1   0           node 33645: node /build/qtwebengine-everywhere-src-6.3.1/src/3rdparty/chromium/third_party/devtools-frontend/src/node_modules/jest-worker/build/workers/processChild.js # {'exe': '/nix/store/2ph85rmc3j8n5k679y4zp0qvqzrmwwkn-nodejs-16.15.0/bin/node'}
```

note the time column. the workers hang since 200 seconds with average load zero (2nd column)

blocked by ... https://github.com/ninja-build/ninja/issues/2164
