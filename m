From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Sun, 03 Jan 2021 07:09:39 +0000
Message-ID: <108276.c753578310@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-753578310
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, update:

```nix
{ stdenv, rustPlatform, fetchFromGitHub
, pkg-config, libevdev, openssl, llvmPackages_latest, linuxHeaders }:

let
  metadata = import ./metadata.nix;
in
rustPlatform.buildRustPackage rec {
  pname = "rkvm";
  version = metadata.rev;

  src = fetchFromGitHub {
    owner = "htrefil";
    repo = pname;
    rev = metadata.rev;
    sha256 = metadata.sha256;
  };

  cargoSha256 = metadata.cargoSha256;

  postPatch = ''
    # patch in libevdev/include + linuxHeaders/include
    sed -i 's|.clang_arg("-I/usr/include/libevdev-1.0/")|.clang_arg("-I${libevdev}/include/libevdev-1.0").clang_arg("-I${linuxHeaders}/include")|g' ./input/build.rs
  '';

  nativeBuildInputs = [ pkg-config openssl llvmPackages_latest.libclang ];
  LIBCLANG_PATH = "${llvmPackages_latest.libclang}/lib";
  buildInputs = [ libevdev openssl linuxHeaders ];

  meta = with stdenv.lib; {
    description = "Virtual KVM switch for Linux machines";
    homepage = "https://github.com/htrefil/rkvm";
    license = licenses.mit;
    maintainers = [ maintainers.colemickens ];
  };
}
```

error:
```
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95> error: failed to run custom build command for `input v0.2.0 (/build/source/input)`
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95> Caused by:
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   process didn't exit successfully: `/build/source/target/release/build/input-8e4ca7164380d3b7/build-script-build` (exit code: 101)
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   --- stdout
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   cargo:rerun-if-changed=glue/glue.h
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   cargo:rustc-link-lib=evdev
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   --- stderr
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   /nix/store/0avnch9kw2il7xqssha6ahxx03i38xi9-linux-headers-5.9.8/include/linux/input.h:13:10: fatal error: 'sys/time.h' file not found
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   /nix/store/0avnch9kw2il7xqssha6ahxx03i38xi9-linux-headers-5.9.8/include/linux/input.h:13:10: fatal error: 'sys/time.h' file not found, err: true
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: ()', input/build.rs:21:10
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95> warning: build failed, waiting for other jobs to finish...
rkvm-ec404c69b38f7feff5103f898612734ee8d7ee95> error: build failed
```
