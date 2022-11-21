From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Mon, 21 Nov 2022 02:07:12 +0000
Message-ID: <200977.rc1027446624@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1027369844@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1027369844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027446624
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # probably possible to get an X server running in the build but seems hard.
> +  doCheck = false;
> +  checkPhase = ''
> +    make test
> +  '';
> +
> +  RUST_BACKTRACE = "full";
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

`RUST_BACKTRACE` is not needed, it's just a vestige of development that I've now removed.

`LIBCLANG_PATH` is required but I'm not well-versed enough in these C libraries to know why. Not including it yields this error
```
error: failed to run custom build command for `headers v0.1.0 (/build/source/src/headers)`

Caused by:
  process didn't exit successfully: `/build/source/src/target/release/build/headers-ce9f3c3aabdd9ea3/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at 'Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"', /build/cargo-vendor-dir/bindgen-0.53.3/src/lib.rs:1956:31
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
make: *** [makefile:35: dmenu] Error 101
```
So I followed the error's advice and looked at the dependencies to see where I could find the `.so` files mentioned -- I found them and set `LIBCLANG_PATH` to the place where they lived.
