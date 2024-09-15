From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Sun, 15 Sep 2024 20:43:37 +0000
Message-ID: <124963.c2351785445@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2351785445
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok little update on compiling from sources:
```nix{ pkgs ? import <nixpkgs> {}, ... }:
pkgs.mkShell {
  packages = with pkgs; [
    stdenv.cc.cc
    bash
    curl
  ];
  
  shellHook = ''
     # get unreal source code.
     cd UnrealEngine
     steam-run Setup.sh
     # will fail on curl missing ca file for server.
     # search for curl in files with type shell script in dolphin....
     # probably Engine/Build/BatchFiles/Linux/SetupToolchain.sh // add -k to curl call to skip verification
     steam-run GenerateProjectFiles.sh
     steam-run make
     # once build you can run Engine/Binaries/Linux/UnrealEditor with steam-run
  '';
}
```
I managed to compile it from the sources. I made 5.4.4 working and have been able to load a project and run around in it.
I don't know if anything else is not working, but it takes forever of course to compile. Well maybe I will now get around learning UE and see what linux is lacking.
