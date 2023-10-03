From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: HyperHDR
Date: Tue, 03 Oct 2023 05:46:11 +0000
Message-ID: <258617.c1744250709@nixpkgs.nixlore.dev>
In-Reply-To: <258617@nixpkgs.nixlore.dev>
References: <258617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258617#issuecomment-1744250709
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I got this to build myself. The biggest showstopper that I found is the mdns library. It is downloaded by cmake (which cannot be disabled) instead of using submodules like the other dependencies do.  However, this is fixed in master so I have simply used that for now.
```nix
{ stdenv, lib, fetchFromGitHub
, cmake, wrapQtAppsHook, perl
, pkg-config, alsa-lib
, flatbuffers, protobuf, mbedtls
, hidapi, libcec, libusb1
, libX11, libxcb, libXrandr, python3
, qtbase, qtserialport, qtsvg, qtx11extras
}:

stdenv.mkDerivation rec {
  pname = "hyperhdr";
  version = "19.0.0.0";

  src = fetchFromGitHub {
    owner = "awawa-dev";
    repo = pname;
    #rev = "v${version}";
    rev = "bc366b5";
    sha256 = "sha256-6WphQkmgQ88mHmoe6KXtzOYLis0+JGJZMI1ntK0iGXg=";
    fetchSubmodules = true;
  };

  buildInputs = [
    hidapi
    libusb1
    libX11
    libxcb
    libXrandr
    alsa-lib
    flatbuffers
    protobuf
    pkg-config
    mbedtls
    python3
    qtbase
    qtserialport
    qtsvg
    qtx11extras
  ] ++ lib.optional stdenv.isLinux libcec;

  nativeBuildInputs = [
    cmake wrapQtAppsHook
  ] ++ lib.optional stdenv.isDarwin perl; # for macos bundle

#   patchPhase =  ''
#   '' ;

  cmakeFlags = [
    "-DENABLE_DEPLOY_DEPENDENCIES=OFF"
    "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
    "-DUSE_SYSTEM_PROTO_LIBS=ON"
    "-DUSE_SYSTEM_MBEDTLS_LIBS=ON"
    # "-DENABLE_BONJOUR=OFF"  # Bonjour library is uncleanly downloaded in version <=19.
    # "-DUSE_SYSTEM_QMDNS_LIBS=ON"  # qmdnsengine not in nixpkgs yet
  ];

  meta = with lib; {
    description = "An opensource Bias or Ambient Lighting implementation";
    homepage = "https://github.com/hyperion-project/hyperion.ng";
    license = licenses.mit;
    maintainers = with maintainers; [];
    platforms = platforms.unix;
  };
}

```
