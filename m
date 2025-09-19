From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Veloren Vulkan launch error
Date: Fri, 19 Sep 2025 10:09:32 +0000
Message-ID: <166101.c3311565365@nixpkgs.nixlore.dev>
In-Reply-To: <166101@nixpkgs.nixlore.dev>
References: <166101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166101#issuecomment-3311565365
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This from https://github.com/iced-rs/iced/issues/2385#issuecomment-2628864630 fixed `Panic reason: called `Result::unwrap()` on an `Err` value: Os(OsError { line: 89, file: "/root/.cargo/registry/src/index.crates.io-1949cf8c6b5b557f/winit-0.30.12/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })`
```nix
let
  pkgs = import <nixpkgs> { };
in
pkgs.mkShell rec {

  nativeBuildInputs = with pkgs; [
    pkg-config
  ];

  buildInputs = with pkgs; [
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXi
    xorg.libxcb
    libxkbcommon
    vulkan-loader
    wayland
  ];

  shellHook = ''
    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${builtins.toString (pkgs.lib.makeLibraryPath buildInputs)}";
  '';

}
```
Didn't test pruning the `buildInputs`
