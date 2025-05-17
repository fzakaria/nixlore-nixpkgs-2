From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: perftest
Date: Sat, 17 May 2025 16:22:39 +0000
Message-ID: <229181.c2888479761@nixpkgs.nixlore.dev>
In-Reply-To: <229181@nixpkgs.nixlore.dev>
References: <229181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229181#issuecomment-2888479761
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash has mysteriously changed to `sha256-TRIJYbe+9K/6wIq5bPU5vfND8enYfrzRJRKbb4jWlMc=`...

Here's a one-liner to build a standalone package:
1. Save the derivation script to a file, e.g. `default.nix`. It should e.g. include the following:
```nix
{ stdenv, fetchFromGitHub, libtool, automake, autoconf, rdma-core, pciutils }:
stdenv.mkDerivation rec {
  pname = "perftest";
  version = "24.04.0-0.41";

  src = fetchFromGitHub {
    owner = "linux-rdma";
    repo = "${pname}";
    rev = "${version}";
    hash = "sha256-TRIJYbe+9K/6wIq5bPU5vfND8enYfrzRJRKbb4jWlMc=";
  };

  nativeBuildInputs = [
    libtool
    automake
    autoconf
  ];

  buildInputs = [
    rdma-core.dev
    pciutils
  ];

  configurePhase = ''
    ./autogen.sh
    ./configure --prefix $out
  '';
}
```
2. Run `nix-build -E '(import <nixpkgs> {}).callPackage ./default.nix {}'`
3. The result is now stored in `result`, e.g. `result/bin/ib_write_bw`
