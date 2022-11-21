From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix path to libcxx includes for cross compilers
Date: Mon, 21 Nov 2022 13:02:52 +0000
Message-ID: <202189.c1322033993@nixpkgs.nixlore.dev>
In-Reply-To: <202189@nixpkgs.nixlore.dev>
References: <202189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202189#issuecomment-1322033993
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to reproduce:
```nix
{
  inputs = {
    nixpkgs-before.url = "github:NixOS/nixpkgs";
    nixpkgs-after.url = "github:NixOS/nixpkgs?ref=pull/202189/head";
  };
  outputs = { self, nixpkgs-before, nixpkgs-after }:
    let
      pkgs = nixpkgs: import nixpkgs { system = "x86_64-linux"; };
      native = nixpkgs: (pkgs nixpkgs).llvmPackages_14.stdenv;
      cross = nixpkgs: (pkgs nixpkgs).pkgsCross.aarch64-multiplatform.llvmPackages_14.stdenv;
      test = nixpkgs: make: (make nixpkgs).mkDerivation {
        name = "test";
        buildCommand = ''
          $CXX ${builtins.toFile "test.cc" ''
            #include <cassert>
            int main() {}
          ''} -o $out
        '';
      };
    in
    {
      packages.x86_64-linux = {
        native-before = test nixpkgs-before native;
        native-after = test nixpkgs-after native;
        cross-before = test nixpkgs-before cross;
        cross-after = test nixpkgs-after cross;
      };
    };
}
```
