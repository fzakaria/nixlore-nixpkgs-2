From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VGC Illustration and Animation
Date: Fri, 16 Sep 2022 10:30:49 +0000
Message-ID: <191477.c1249202536@nixpkgs.nixlore.dev>
In-Reply-To: <191477@nixpkgs.nixlore.dev>
References: <191477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191477#issuecomment-1249202536
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a [package definition available from my NixOS config](https://github.com/foo-dogsquared/nixos-config/blob/39e11eac71d7e2788ebb0137ffb2cee887eb0160/pkgs/vgc/default.nix) but it currently cannot be built due to https://github.com/NixOS/nixpkgs/issues/180054. Here's the archived text in case the repo has vanished for some reason.

```nix
{ stdenv
, lib
, fetchFromGitHub
, wrapQtAppsHook
, cmake
, python3
, harfbuzz
, freetype
, libGLU
, git
}:

# TODO: Get rid of the build date or at least set the build date to zero to be
# reproducible.
stdenv.mkDerivation rec {
  pname = "vgc";
  version = "unstable-2022-08-27";

  src = fetchFromGitHub {
    owner = "vgc";
    repo = "vgc";
    rev = "e7db360f27b059c3dfd0e002c6b29f6a558edd47";
    sha256 = "sha256-yHQKOMBfMVS9+mwulgTEFOl9bE5CA+psJUaE432YTmo=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [ wrapQtAppsHook cmake harfbuzz ];

  buildInputs = [ python3 git freetype libGLU ];

  meta = with lib; {
    # Harfbuzz CMake path is not correct. See NixOS/nixpkgs#180054 for the
    # specific issue. Wait until this has been resolved.
    broken = true;
    homepage = "https://www.vgc.io/";
    description =
      "Upcoming suite of vector-drawing applications that makes use of Vector Graphics Complex (VGC)";
    license = licenses.asl20;
  };
}
```
