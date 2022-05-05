From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Thu, 05 May 2022 10:17:16 +0000
Message-ID: <171418.rc865757076@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864786329@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864786329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r865757076
X-GitHub-Login: sternenseemann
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

Doing all things at once was kind of my point. E.g. `clangUseLLVM` doesn't really work well outside of a platform that actually has `useLLVM = true` and  `linker = "lld"` which is why it's used nowhere in nixpkgs except in the cross stdenv. In fact all LLVM stdenvs currently have this sometimes inconvenient property of respecting the platform to an extent, see this hack in firefox: https://github.com/NixOS/nixpkgs/blob/879951577d17a74f69a44e9f67f3fb65c31b9c03/pkgs/applications/networking/browsers/firefox/common.nix#L151-L153

 So arguably this PR is two things at once: adding windows llvm cross and making compiler-rt / lld detecteable independently from the platform (i.e. from the wrappers) at the same time.
