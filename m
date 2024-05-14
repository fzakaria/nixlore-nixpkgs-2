From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: perftest
Date: Tue, 14 May 2024 03:22:23 +0000
Message-ID: <229181.c2109202587@nixpkgs.nixlore.dev>
In-Reply-To: <229181@nixpkgs.nixlore.dev>
References: <229181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229181#issuecomment-2109202587
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Nix
{ stdenv, fetchFromGitHub, libtool, automake, autoconf, rdma-core, pciutils, ... }:
stdenv.mkDerivation rec {
  pname = "perftest";
  version = "24.04.0-0.41";

  src = fetchFromGitHub {
    owner = "linux-rdma";
    repo = "${pname}";
    rev = "${version}";
    hash = "sha256-azhB8BDtEpPxOPSTW+iOLF2IQbTgUgIjYWdv987dhvc=";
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

  # buildPhase = "make";
  # installPhase = "make install";
}

```
