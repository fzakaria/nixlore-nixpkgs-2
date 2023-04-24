From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 24 Apr 2023 11:09:06 +0000
Message-ID: <215905.c1519932500@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1519932500
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So turns out the 2.5.0 version did not buils and I forgot to check. I tried to fix the build build but I got struck at yje following error:
> > ```
> > ; nix build .#firefoxpwa                                                                    # took 23m18s zsh 
> > warning: binary cache 'http://127.0.0.1:12304' is for Nix stores with prefix 'Nix::Store::getStoreDir', not '/nix/store'
> > error: builder for '/nix/store/2kxbhaqsxdvb8p98zvqmqrd9wnpv39dx-firefoxpwa-unwrapped-2.5.0.drv' failed with exit code 101;
> >        last 25 log lines:
> >        >   running: "gcc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "bzip2-1.0.8" "-D_FILE_OFFSET_BITS=64" "-DBZ_NO_STDIO" "-o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/compress.o" "-c" "bzip2-1.0.8/compress.c"
> >        >   exit status: 0
> >        >   running: "gcc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "bzip2-1.0.8" "-D_FILE_OFFSET_BITS=64" "-DBZ_NO_STDIO" "-o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/decompress.o" "-c" "bzip2-1.0.8/decompress.c"
> >        >   exit status: 0
> >        >   running: "gcc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "bzip2-1.0.8" "-D_FILE_OFFSET_BITS=64" "-DBZ_NO_STDIO" "-o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/bzlib.o" "-c" "bzip2-1.0.8/bzlib.c"
> >        >   exit status: 0
> >        >   cargo:rerun-if-env-changed=AR_x86_64-unknown-linux-gnu
> >        >   AR_x86_64-unknown-linux-gnu = None
> >        >   cargo:rerun-if-env-changed=AR_x86_64_unknown_linux_gnu
> >        >   AR_x86_64_unknown_linux_gnu = None
> >        >   cargo:rerun-if-env-changed=HOST_AR
> >        >   HOST_AR = None
> >        >   cargo:rerun-if-env-changed=AR
> >        >   AR = Some("ar")
> >        >   running: "ar" "cq" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/libbz2.a" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/blocksort.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/huffman.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/crctable.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/randtable.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/compress.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/decompress.o" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/bzip2-1.0.8/bzlib.o"
> >        >   exit status: 0
> >        >   running: "ar" "s" "/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib/libbz2.a"
> >        >   exit status: 0
> >        >   cargo:rustc-link-lib=static=bz2
> >        >   cargo:rustc-link-search=native=/build/native/target/x86_64-unknown-linux-gnu/release/build/bzip2-sys-3b02640410b495aa/out/lib
> >        >
> >        >   --- stderr
> >        >   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }', /build/cargo-vendor-dir/bzip2-sys-0.1.11+1.0.8/build.rs:44:64
> >        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> >        > warning: build failed, waiting for other jobs to finish...
> >        For full logs, run 'nix log /nix/store/2kxbhaqsxdvb8p98zvqmqrd9wnpv39dx-firefoxpwa-unwrapped-2.5.0.drv'.
> > error: 1 dependencies of derivation '/nix/store/q84mn5n28bzngcvfai1lbywqbsrrhm4j-firefoxpwa-2.5.0.drv' failed to build
> > ```
> 
> Hi, it builds for me on x86_64-linux, what is your architecture? It seems that you need to build `bzip2` from source, but that I did not need to!

The error is in the build of `firefoxpwa-unwrapped`,did you do any change to the code? Rebase to latest master?
