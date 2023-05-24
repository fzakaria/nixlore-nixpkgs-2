From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 24 May 2023 12:36:09 +0000
Message-ID: <230881.rc1204047988@nixpkgs.nixlore.dev>
In-Reply-To: <230881.rc1203388663@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev> <230881.rc1203388663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#discussion_r1204047988
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -1,199 +1,246 @@
> [...]
> -      mv $out/bin/rocfft_rtc_helper $out
> -      rm -r $out/bin/*
> -      mv $out/rocfft_rtc_helper $out/bin
> +  # To avoid output limit exceeded errors in hydra, we build kernel
> +  # device libs and the kernel RTC cache database in separate derivations
> +  #
> +  # TODO: Figure out why parallel linking isn't working with hipcc
> +  # (-fuse-ld=lld is used by default in rocmClangStdenv)

I’m not sure about the context of what the parallel linking here is, but there’s a couple of things that could happen:
1. If it is GPU code, it’s probably forced to use LTO, i.e. the compiler writes its IR into the .o files and the linker merges all the IR and then compiles it all at once. (Function calls and linking are hard on GPUs, so LTO is or at least was used, I’m not perfectly up-to-date on the state in hip.)
2. If it’s CPU code involving LLVM, linking is often limited to just a couple threads because you run out of RAM when using ld.bfd and compiling in debug mode.
