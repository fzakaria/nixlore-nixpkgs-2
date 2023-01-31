From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.1 -> 1.67.0
Date: Tue, 31 Jan 2023 22:44:31 +0000
Message-ID: <212811.c1411173622@nixpkgs.nixlore.dev>
In-Reply-To: <212811@nixpkgs.nixlore.dev>
References: <212811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212811#issuecomment-1411173622
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 63f869f5ff10b570fcf3a0d002a7aa25938f6f9f `rustc: 1.66.1 -> 1.67.0` broke `mesa` build as:

```
mesa> FAILED: src/gallium/frontends/rusticl/libmesa_rust_gen.rlib
mesa> rustc -C linker=gcc --color=always --crate-type rlib --edition=2021 -g -C relocation-model=pic --crate-name mesa_rust_gen --emit dep-info=src/gallium/frontends/rusticl/mesa_rust_gen.d --emit link -Aclippy::all -Anon_snake_case -Anon_camel_case_types -Anon_upper_case_globals -o src/gallium/frontends/rusticl/libmesa_rust_gen.rlib -l static=gallium -l static=libclc -l dylib=drm -L/nix/store/b1wsi4cgaa8z2shavljy6b2xgv0ry4f8-llvm-15.0.7-lib/lib -l dylib=LLVM-15 -l dylib=m -l dylib=z -l dylib=clang-cpp -L/nix/store/b1wsi4cgaa8z2shavljy6b2xgv0ry4f8-llvm-15.0.7-lib/lib -l dylib=LLVM-15 -l dylib=LLVMSPIRVLib -l dylib=z -l dylib=m -L src/gallium/auxiliary -L src/compiler/clc -L /nix/store/fi50i5ylcyivbhhycsaz3jrxlr7zqm5v-libdrm-2.4.114/lib -L /nix/store/h5cq2sbsmhlpl2apg4dw4hvksrg8adwx-zlib-1.2.13/lib -L /nix/store/ingcnm6snwasnis754fxdfnmfa0fl80p-clang-15.0.7-lib/lib -L /nix/store/94hkq499qbg2zhks6y9zd8z3m32h3smb-SPIRV-LLVM-Translator-15.0.0/lib src/gallium/frontends/rusticl/rusticl_mesa_bindings.rs
mesa> error: failed to add native library src/gallium/auxiliary/libgallium.a: Unsupported archive identifier
mesa> error: aborting due to previous error
```
