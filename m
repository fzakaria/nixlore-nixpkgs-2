From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: codon
Date: Thu, 23 Mar 2023 18:50:06 +0000
Message-ID: <221705.c1481726762@nixpkgs.nixlore.dev>
In-Reply-To: <221705@nixpkgs.nixlore.dev>
References: <221705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221705#issuecomment-1481726762
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't compile it properly, but if you want to run the official binaries on NixOS, this does the job:
```nix
{ stdenv, lib
, fetchurl
, autoPatchelfHook
}:

stdenv.mkDerivation rec {
  pname = "codon";
  version = "v0.15.5";

  src = fetchurl {
    url = "https://github.com/exaloop/codon/releases/download/v0.15.5/codon-linux-x86_64.tar.gz";
    sha256 = "sha256-lXtqJ8DMbJh9nTApVMkyQTFAB4VgU8JaIRZYJ3SVkZg=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  sourceRoot = ".";

  installPhase = ''
    mv codon-deploy $out
  '';

  meta = with lib; {
    homepage = "https://github.com/exaloop/codon";
    description = "A high-performance, zero-overhead, extensible Python compiler using LLVM";
    platforms = platforms.linux;
  };
}
```
