From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenUtau
Date: Tue, 01 Aug 2023 02:09:19 +0000
Message-ID: <236003.c1659456851@nixpkgs.nixlore.dev>
In-Reply-To: <236003@nixpkgs.nixlore.dev>
References: <236003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236003#issuecomment-1659456851
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yavko @r3n3gad3p3arl I've tried working on this too, and had no luck. I've not used any references, but as you've said, I'm going to look into Ryujinx and osu-lazer - although I highly doubt if they're going to be any helpful - there's a whole lot of dependencies missing probably, and the logs are misleading. Here's what I was able to come up with:
```nix
{
  pkgs ? import <nixpkgs> {},
  lib ? pkgs.lib,
  fetchFromGitHub ? pkgs.fetchFromGitHub,
  buildDotnetModule ? pkgs.buildDotnetModule,
  dotnetCorePackages ? pkgs.dotnetCorePackages,
  libICE ? pkgs.xorg.libICE,
  libSM ? pkgs.xorg.libSM,
  libXi ? pkgs.xorg.libXi,
  libXcursor ? pkgs.xorg. libXcursor,
  libXext ? pkgs.xorg.libXext,
  libXrandr ? pkgs.xorg.libXrandr,
  fontconfig ? pkgs.fontconfig,
  glew ? pkgs.glew
}:

buildDotnetModule rec {
  pname = "openutau";
  version = "0.1.184";

  src = fetchFromGitHub {
    owner = "stakira";
    repo = "OpenUtau";
    rev = "build/${version}";
    sha256 = "1axasz9smzg0crkf67597rx7pyjr61h6yby6by28807wrlh0g6vw";
  };
  
  runtimeDeps = [
    libICE
    libSM
    libXi
    libXcursor
    libXext
    libXrandr
    fontconfig
    glew
  ];

  projectFile = "OpenUtau/OpenUtau.csproj";
  testProjectFile  = "OpenUtau.Test/OpenUtau.Test.csproj";
  doCheck = true;
  nugetDeps = ./deps.nix;
  selfContainedBuild = true;
  buildType = "Release";

  meta = with lib; {
    homepage = "https://www.openutau.com/";
    description = "Open singing synthesis platform / Open source UTAU successor ";
    longDescription = ''
    OpenUtau is a free, open-source editor made for the UTAU community.
    '';
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
```
The stuff after `?` needs to be removed for nixpkgs, but since I'm trying this out on nix-build, I had to add them.
