From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Wed, 22 Jun 2022 19:35:00 +0000
Message-ID: <178620.c1163525078@nixpkgs.nixlore.dev>
In-Reply-To: <178620@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#issuecomment-1163525078
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails on linux:

```
...
cache:INFO:  - ok
error: undefined symbol: main/__main_argc_argv (referenced by top-level compiled C/C++ code)
warning: Link with `-sLLD_REPORT_UNDEFINED` to get more information on undefined symbols
warning: To disable errors for undefined symbols use `-sERROR_ON_UNDEFINED_SYMBOLS=0`
warning: _main may need to be added to EXPORTED_FUNCTIONS if it arrives from a system library
warning: To build in STANDALONE_WASM mode without a main(), use emcc --no-entry
Error: Aborting compilation due to previous errors
emcc: error: '/nix/store/lmh4dfiai7bs3ryyvvj4zfzbs7i3rzq6-nodejs-16.15.0/bin/node /nix/store/541iiim5rp8irjfdv2gl0ax5d37k816q-emscripten-3.1.14/share/emscripten/src/compiler.js /build/tmply98mnch.json' failed (returned 1)
error: builder for '/nix/store/35l2nn00962z6qpyjp8q0ncm2khvbvga-emscripten-3.1.14.drv' failed with exit code 1;
       last 10 log lines:
       > cache:INFO:  - ok
       > cache:INFO: generating system asset: sysroot/lib/wasm32-emscripten/struct_info.json... (this will be cached in "/nix/store/541iiim5rp8irjfdv2gl0ax5d37k816q-emscripten-3.1.14/share/emscripten/cache/sysroot/lib/wasm32-emscripten/struct_info.json" for subsequent builds)
       > cache:INFO:  - ok
       > error: undefined symbol: main/__main_argc_argv (referenced by top-level compiled C/C++ code)
       > warning: Link with `-sLLD_REPORT_UNDEFINED` to get more information on undefined symbols
       > warning: To disable errors for undefined symbols use `-sERROR_ON_UNDEFINED_SYMBOLS=0`
       > warning: _main may need to be added to EXPORTED_FUNCTIONS if it arrives from a system library
       > warning: To build in STANDALONE_WASM mode without a main(), use emcc --no-entry
       > Error: Aborting compilation due to previous errors
       > emcc: error: '/nix/store/lmh4dfiai7bs3ryyvvj4zfzbs7i3rzq6-nodejs-16.15.0/bin/node /nix/store/541iiim5rp8irjfdv2gl0ax5d37k816q-emscripten-3.1.14/share/emscripten/src/compiler.js /build/tmply98mnch.json' failed (returned 1)
       For full logs, run 'nix log /nix/store/35l2nn00962z6qpyjp8q0ncm2khvbvga-emscripten-3.1.14.drv'.
```
