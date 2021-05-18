From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 15:41:44 +0000
Message-ID: <123524.rc634508729@nixpkgs.nixlore.dev>
In-Reply-To: <123524.rc634477233@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.rc634477233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634508729
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -3,7 +3,6 @@
>  let
>  
>    useLLVM = stdenv.hostPlatform.useLLVM or false;
> -  isDarwin = stdenv.hostPlatform.isDarwin;
>    bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";

I've pushed an approximation of this with a couple of changes: On darwin we always `haveLibc` so I omitted `isNewDarwinBootstrap` from the branches it will never affect. Secondly, and perhaps I misunderstand, but the sanitizers/xray/libfuzzer/profile features should work on Darwin, so removing them as part of `isNewDarwinBootstrap` seems wrong. I don't know why it doesn't build for aarch64-darwin though.
