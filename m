From: "dtetruash-nl" <dtetruash-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Fri, 22 Nov 2024 18:46:39 +0000
Message-ID: <124963.c2494522780@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2494522780
X-GitHub-Login: dtetruash-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally found a proper way to use it.
>
> I have vscode (non-FHS) installed, with direnv.
>
> I installed the zipped binaries of ue5.5 preview linux version from Unreal Engine website : [unrealengine.com/en-US/linux](https://www.unrealengine.com/en-US/linux)
>
> I run vscode on my project, with this shell.nix (change the shell to your preference) :
>
> ```nix
> { pkgs ? import <nixpkgs> {} }:
> (pkgs.buildFHSEnv rec {
>   name = "UnrealEditor";
> 
>   stdenv = pkgs.llvmPackages_18.stdenv;
> 
>   targetPkgs = pkgs: (with pkgs;
>     [ udev
>       alsa-lib
>       mono
>       dotnet-sdk
>       stdenv
>       clang_18
>       icu
>      ...
>  ```
Is there a reason you don't use the `targetPkgs` variable you defined?
