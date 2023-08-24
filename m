From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang can't build Windows executables: "unsupported option '-fPIC' for target 'i386-pc-windows-msvc18.0.0'"
Date: Thu, 24 Aug 2023 17:20:22 +0000
Message-ID: <246436.c1692122734@nixpkgs.nixlore.dev>
In-Reply-To: <246436@nixpkgs.nixlore.dev>
References: <246436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246436#issuecomment-1692122734
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround, wrap `clang` and `clang++` with something that adds the include path from the `clang-unwrapped.lib` include directory:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  my-llvm = pkgs.llvmPackages_15;
  my-clang-unwrapped = my-llvm.clang-unwrapped;

  # Raw (unwrapped) clang, but still with the standard include directory.
  # Needed because we can't reuse *all* headers from MSVC; we still need to use some of clang's headers when compiling with clang.
  make-my-clang-wrapper = program: pkgs.writeScriptBin program ''
    #!/bin/sh
    exec ${my-clang-unwrapped.out}/bin/${program} -isystem ${pkgs.lib.getOutput "lib" my-clang-unwrapped}/lib/clang/${my-llvm.release_version}/include "$@"
  '';
  my-clang-wrapper = make-my-clang-wrapper "clang";
  my-clangxx-wrapper = make-my-clang-wrapper "clang++";
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    bash
    my-clang-wrapper
    my-clangxx-wrapper
    my-clang-unwrapped
    my-llvm.lld
    cmake ninja # etc...
  ];
}
```
Going to leave this open, maybe it makes sense for `clang-wrapper` to support this better natively...
