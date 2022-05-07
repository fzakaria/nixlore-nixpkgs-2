From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Sat, 07 May 2022 16:51:03 +0000
Message-ID: <171418.rc867372169@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864786329@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864786329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r867372169
X-GitHub-Login: Ericson2314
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

That plan looks good to me. I am also undecided about that this strings; strings are nice to match `*Platform`, but `is*` handles "none of the above" nicely allowing "anonymous' options.
