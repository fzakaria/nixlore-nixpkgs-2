From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Thu, 09 Dec 2021 13:07:12 +0000
Message-ID: <140774.c989836122@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-989836122
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann Indeed, you are correct. I've just checked on my x86_darwin system and there is a reference from `out` -> `bin` but no reference from `bin` -> `out`, so it looks as though the `ghcid` binary is the problem. I've uploaded it here for other people to take a look at, but I'll see if I can figure out where the reference is coming from. The bad references can be seen with `strings ghcid | grep wihaahmwj1hksyf1`.
>
> [ghcid-bin-aarch64-darwin.tar.gz](https://github.com/NixOS/nixpkgs/files/7653551/ghcid-bin-aarch64-darwin.tar.gz)
>
> Update: After throwing the binary into ghidra to see where the referencies are coming from , it looks as though they are values of the haskell functions: `getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir`:
>
> https://user-images.githubusercontent.com/222664/144703190-245b3554-4424-49dd-893c-cd634769a67d.png
>
> These symbols don't exist in the `x86_64-darwin` binary.

cc @angerman is this a bug in GHC dead tree elimination for arm/darwin?
