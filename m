From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onagre
Date: Mon, 08 May 2023 03:02:46 +0000
Message-ID: <230604.c1537669632@nixpkgs.nixlore.dev>
In-Reply-To: <230604@nixpkgs.nixlore.dev>
References: <230604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230604#issuecomment-1537669632
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the dependencies are so I am spraying and praying my build inputs

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, cmake
, pkgconfig
, freetype
, expat
, fontconfig
, gperf
, libGL
, libxkbcommon
, vulkan-headers
, vulkan-loader
, vulkan-tools
, wayland
, wayland-protocols
, swiftshader
, xorg
}:

rustPlatform.buildRustPackage rec {
  pname = "onagre";
  version = "1.0.0-alpha.0";

  src = fetchFromGitHub {
    owner = "oknozor";
    repo = pname;
    rev = version;
    hash = "sha256-hP+slfCWgsTgR2ZUjAmqx9f7+DBu3MpSLvaiZhqNK1Q=";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "pop-launcher-1.2.1" = "sha256-LeKaJIvooD2aUlY113P0mzxOcj63sGkrA0SIccNqCLY=";
    };
  };

  cargoSha256 = "sha256-IOhAGrAiT2mnScNP7k7XK9CETUr6BjGdQVdEUvTYQT4=";

  postPatch = ''
    cp ${./Cargo.lock} Cargo.lock
  '';

  nativeBuildInputs = [ cmake pkgconfig ];
  buildInputs = [
    freetype
    expat
    fontconfig
    gperf
    libGL
    libxkbcommon
    vulkan-headers
    vulkan-loader
    vulkan-tools
    wayland
    wayland-protocols
    swiftshader
  ] ++ (with xorg; [
    libX11
    libXcursor
    libXi
    libXrandr
    libxcb
  ]);

  LD_LIBRARY_PATH = "${lib.makeLibraryPath buildInputs}";

  meta = with lib; {
    description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
    homepage = "https://github.com/oknozor/onagre";
    license = licenses.mit;
    maintainers = [ maintainers.jfvillablanca ];
    platforms = platforms.linux;
  };
}
```

I have a new panic error, so a step in the right direction (?) maybe

```console
[user@system:~]$ RUST_BACKTRACE=1 ./result/bin/onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Custom { kind: Other, error: "could not acquire lock on \"/home/jmfv/.local/share/onagre/db\": Os { code: 11, kind: WouldBlock, message: \"Resource temporarily unavailable\" }" })', src/db/mod.rs:29:37
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: onagre::app::run
   4: onagre::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
