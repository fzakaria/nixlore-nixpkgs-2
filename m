From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Wed, 30 Mar 2022 17:51:54 +0000
Message-ID: <109571.c1083439880@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-1083439880
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build is not hermetic, this is why it's failing. The issue comes from `rusty_v8` that tries to download first `v8`, then `gn`. The logic is at https://github.com/denoland/rusty_v8/blob/v0.33.0/build.rs.

I have tried to apply [this patch](https://gist.github.com/ereslibre/8227a37fdc4b9c46f41e92e2d48ea7ed) on top of this expression.

Now the problem is that the `gn` version in the nix tree is not new enough to parse the `//v8/BUILD.gn` bundled on the `v8` crate:


```
  gn gen --root=/build/wasmtime-0.32.1-vendor.tar.gz/v8 /build/source/target/x86_64-unknown-linux-gnu/release/gn_out
  running: "/nix/store/ymarl788sscc8rcgr7hnx8lpcqi9x3b5-gn-unstable-2020-03-09/bin/gn" "--root=/build/wasmtime-0.32.1-vendor.tar.gz/v8" "gen" "/build/source/target/x86_64-unknown-linux-gnu/release/gn_out" "--args=is_debug=false v8_enable_handle_zapping=false clang_base_path=\"/nix/store/pv4c3d549ifd5lgpm4s5myl8arkd93b2-clang-wrapper-7.1.0\" treat_warnings_as_errors=false clang_use_chrome_plugins=false"
  ERROR at //v8/BUILD.gn:3456:16: Unknown function.
      sources += filter_include(v8_third_party_heap_files, [ "*.h" ])
                 ^-------------
  See //BUILD.gn:9:5: which caused the file to be included.
      "//v8:v8",
      ^--------

  --- stderr
  thread 'main' panicked at '
  command did not execute successfully, got: exit status: 1

  build script failed, must exit now', /build/wasmtime-0.32.1-vendor.tar.gz/v8/build.rs:620:3
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
error: builder for '/nix/store/zpj3bss2f6l07vl4zqsbqcacp7kw9kw9-wasmtime-0.32.1.drv' failed with exit code 101
```

Is there a way in which I can use a specific `gn` version (a newer one) that includes `filter_include` and `filter_exclude`? Not sure what an acceptable practice would that be on nixpkgs...

I disregard the option of bumping `gn` itself given: https://github.com/NixOS/nixpkgs/blob/e01c41205234a68a55903e05800e62d0de302e1a/pkgs/development/tools/build-managers/gn/default.nix#L4-L5
