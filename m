From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 19:43:33 +0000
Message-ID: <171418.rc865244104@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864786329@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864786329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r865244104
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/bintools/default.nix b/pkgs/development/compilers/llvm/13/bintools/default.nix
> @@ -1,11 +1,17 @@
> [...]
>      if stdenv.hostPlatform != stdenv.targetPlatform
>      then "${stdenv.targetPlatform.config}-"
>      else "";
> -in runCommand "llvm-binutils-${version}" { preferLocalBuild = true; } ''
> +in runCommand "llvm-binutils-${version}" {
> +  preferLocalBuild = true;
> +  passthru = {
> +    isLLD = true;

> My proposal would be to add this separately bundled with a similar disambiguator added for cctools and GNU binutils as well. bintools-wrapper should also add the missing disambiguators via elaboration.

I don't object to this as an end, but do we need to do it all at once?

> For now stdenv.hostPlatform.linker == "lld" works just as well

No it doesn't, as I've been testing stdenvs using lld which is not the default for the platform.
