From: "v1kko" <v1kko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: voms-clients
Date: Wed, 06 Sep 2023 11:35:28 +0000
Message-ID: <181134.c1708172751@nixpkgs.nixlore.dev>
In-Reply-To: <181134@nixpkgs.nixlore.dev>
References: <181134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181134#issuecomment-1708172751
X-GitHub-Login: v1kko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have wrapped the conda package to create a nix derivation, perhaps it can be of use to someone else as well:

```nix
{ lib, stdenv, fetchurl, openjdk, makeWrapper, coreutils }:

let
  archive = "voms-clients-3.3.2-h27aab58_1.tar.bz2";
in
stdenv.mkDerivation rec{
  pname = "voms-clients";
  version = "3.3.2";

  src = fetchurl {
    url = "https://anaconda.org/conda-forge/${pname}/${version}/download/linux-64/${archive}";
    sha256="a76b6c6aff840fb599585018dc8c96416646c5da73a82e2bce79189d2f3f0708";
  };

  sourceRoot = ".";

  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ openjdk ];

  buildPhase = ''sed -i '/placehold_placehold/d' ./bin/*'';

  installPhase = ''
    mkdir -p $out
    cp -r bin $out
    cp -r share $out
  '';

  postFixup = ''
   wrapProgram $out/bin/voms-proxy-init --set PATH ${lib.makeBinPath [ openjdk coreutils]} \
   --set VOMSCLIENTS_LIBS $out/share/voms-clients/lib/voms-clients
   wrapProgram $out/bin/voms-proxy-destroy --set PATH ${lib.makeBinPath [ openjdk coreutils]} \
   --set VOMSCLIENTS_LIBS $out/share/voms-clients/lib/voms-clients
   wrapProgram $out/bin/voms-proxy-info --set PATH ${lib.makeBinPath [ openjdk coreutils]} \
   --set VOMSCLIENTS_LIBS $out/share/voms-clients/lib/voms-clients
  '';

  meta = with lib; {
    description = "Command-line clients for Virtual Organization Membership Service (VOMS)";
    homepage = "https://italiangrid.github.io/voms-clients/";
    license = licenses.asl20;
    maintainers = [ ];
  };
}
```
