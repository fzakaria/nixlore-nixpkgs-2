From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.64.0 -> 0.65.1
Date: Fri, 28 Apr 2023 06:53:14 +0000
Message-ID: <228307.c1527075439@nixpkgs.nixlore.dev>
In-Reply-To: <228307@nixpkgs.nixlore.dev>
References: <228307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228307#issuecomment-1527075439
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 2d5c19598ad493b31d522ba89d2e683c5964b69a `rust-bindgen: 0.64.0 -> 0.65.1 (#228307)` broke `mesa` build in `staging` and `staging-next`:

```
$ nix build -f. mesa -L
...
FAILED: src/gallium/frontends/rusticl/rusticl_opencl_bindings.rs
/nix/store/nb7fp248ix8zra8452h71vv7ww15adka-rust-bindgen-0.65.1/bin/bindgen ../src/gallium/frontends/rusticl/rusticl_opencl_bindings.h --output /build/mesa-23.0.3/build/src/gallium/frontends/rusticl/rusticl_opencl_bindings.rs --no-convert-floats --use-array-pointers-in-arguments --size_t-is-usize --default-enum-style rust --with-derive-partialeq --with-derive-eq --with-derive-partialord --with-derive-ord --with-derive-hash --with-derive-default --anon-fields-prefix anon_ --disable-header-comment --ignore-functions --raw-line 'unsafe impl std::marker::Sync for _cl_icd_dispatch {}' --allowlist-type 'cl_.*' --allowlist-var 'CL_.*' --new-type-alias-deref 'cl_(mem|image|pipe)_info' --new-type-alias-deref 'cl_kernel_(arg|work_group)_info' --new-type-alias-deref 'cl_(event|profiling)_info' -- -fno-builtin-malloc -DCL_USE_DEPRECATED_OPENCL_1_0_APIS -DCL_USE_DEPRECATED_OPENCL_1_1_APIS -DCL_USE_DEPRECATED_OPENCL_1_2_APIS -DCL_USE_DEPRECATED_OPENCL_2_0_APIS -DCL_USE_DEPRECATED_OPENCL_2_1_APIS -DCL_USE_DEPRECATED_OPENCL_2_2_APIS -DCL_TARGET_OPENCL_VERSION=300 -I/build/mesa-23.0.3/include/. -I/build/mesa-23.0.3/build/include/. -MD -MQ ../src/gallium/frontends/rusticl/rusticl_opencl_bindings.h -MF src/gallium/frontends/rusticl/rusticl_opencl_bindings.h.d
error: unexpected argument '--size_t-is-usize' found

  tip: a similar argument exists: '--no-size_t-is-usize'

Usage: bindgen [FLAGS] [OPTIONS] [HEADER] -- [CLANG_ARGS]...

For more information, try '--help'.
```
