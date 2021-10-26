From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang seems to get a wrong resource root
Date: Tue, 26 Oct 2021 15:40:27 +0000
Message-ID: <141262.c952066061@nixpkgs.nixlore.dev>
In-Reply-To: <141262@nixpkgs.nixlore.dev>
References: <141262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141262#issuecomment-952066061
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi here's a a better expr
can be built standalone with `nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix {}"`
```nix
{ stdenv
, fetchFromGitHub
, llvmPackages_13
, ninja
, cmake
, hwloc
, lttng-ust
, ocl-icd
, opencl-headers
, pkg-config
}:

stdenv.mkDerivation {
  name = "pocl";

  src = fetchFromGitHub {
    owner = "pocl";
    repo = "pocl";
    rev = "160f175900b248923e0b0c3360658d4c5f3567f0";
    sha256 = "1i0c349h3ray5h8bqc9s8ak0vhxiw43b8l8hv62fdq518yb4qjqk";
  };

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    llvmPackages_13.clang
    llvmPackages_13.llvm
  ];

  buildInputs = [
    ocl-icd
    opencl-headers
    hwloc
    lttng-ust
    llvmPackages_13.libclang
  ];

  # This is required because upstreams CMakeLists.txt is wrong and installs stuff in $out/nix/store/..../
  postInstall = ''
    mv $out/nix/store/*/* $out
    rm -r $out/nix
  '';

}
```
