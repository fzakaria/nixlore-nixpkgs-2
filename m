From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 16 Sep 2024 20:26:39 +0000
Message-ID: <124963.c2353921043@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2353921043
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok little update on compiling from sources:
> > ```
> > pkgs.mkShell {
> >   packages = with pkgs; [
> >     stdenv.cc.cc
> >     bash
> >     curl
> >   ];
> >   
> >   shellHook = ''
> >      # get unreal source code.
> >      cd UnrealEngine
> >      steam-run Setup.sh
> >      # will fail on curl missing ca file for server.
> >      # search for curl in files with type shell script in dolphin....
> >      # probably Engine/Build/BatchFiles/Linux/SetupToolchain.sh // add -k to curl call to skip verification
> >      steam-run GenerateProjectFiles.sh
> >      steam-run make
> >      # once build you can run Engine/Binaries/Linux/UnrealEditor with steam-run
> >   '';
> > }
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > I managed to compile it from the sources. I made 5.4.4 working and have been able to load a project and run around in it. I don't know if anything else is not working, but it takes forever of course to compile. Well maybe I will now get around learning UE and see what linux is lacking.
> 
> That's great and all but we (NixOS or the community) can't distribute Unreal rebuilt because of the engine license. And I don't like the idea of rebuilding it when it's already built for linux somewhere we can pick with just a download link ? Ofc there's the LD issues but that can be handled.

Well I for my part could not fix the LD issues. I used autopatchelf and fixed all missing dependencies, but it won't launch a project for me. There would be needed some deeper digging. Compiling from sources went relatively smooth. It only takes a few hours or longer depending on your hardware.
