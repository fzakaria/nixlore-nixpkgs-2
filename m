From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wl-screenrec
Date: Wed, 31 May 2023 04:15:07 +0000
Message-ID: <235103.c1569471028@nixpkgs.nixlore.dev>
In-Reply-To: <235103@nixpkgs.nixlore.dev>
References: <235103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235103#issuecomment-1569471028
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made this a couple weeks ago, not sure if it works well, but here if anyone wants to work on top of this
```nix
pkgs.rustPlatform.buildRustPackage {
      pname = "wl-screenrec";
      version = (builtins.fromTOML (builtins.readFile (inputs.wl-screenrec + "/Cargo.toml"))).package.version;
      src = inputs.wl-screenrec;
      cargoDeps = pkgs.rustPlatform.importCargoLock {lockFile = inputs.wl-screenrec + "/Cargo.lock";};
      cargoLock.lockFile = inputs.wl-screenrec + "/Cargo.lock";
      nativeBuildInputs = with pkgs; [pkg-config wayland-scanner clang clang.cc.lib];
      LIBCLANG_PATH = "${pkgs.clang.cc.lib}/lib";
      preConfigure = ''
        export LIBCLANG_PATH="${pkgs.clang.cc.lib}/lib"
      '';
      nativeCheckInputs = [pkgs.clang];
      passthru = {inherit (pkgs) clang;};
      preBuild = let
        inherit (pkgs) stdenv lib;
      in ''
        export BINDGEN_EXTRA_CLANG_ARGS="$(< ${stdenv.cc}/nix-support/libc-crt1-cflags) \
              $(< ${stdenv.cc}/nix-support/libc-cflags) \
              $(< ${stdenv.cc}/nix-support/cc-cflags) \
              $(< ${stdenv.cc}/nix-support/libcxx-cxxflags) \
              ${lib.optionalString stdenv.cc.isClang "-idirafter ${stdenv.cc.cc}/lib/clang/${lib.getVersion stdenv.cc.cc}/include"} \
              ${lib.optionalString stdenv.cc.isGNU "-isystem ${stdenv.cc.cc}/include/c++/${lib.getVersion stdenv.cc.cc} -isystem ${stdenv.cc.cc}/include/c++/${lib.getVersion stdenv.cc.cc}/${stdenv.hostPlatform.config} -idirafter ${stdenv.cc.cc}/lib/gcc/${stdenv.hostPlatform.config}/${lib.getVersion stdenv.cc.cc}/include"} \
            "
      '';
      buildInputs = with pkgs; [
        wayland
        wayland-protocols
        ffmpeg
        x264
        libpulseaudio
        ocl-icd
        opencl-headers
        clang.cc.lib
      ];
    }
```
