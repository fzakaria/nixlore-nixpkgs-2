From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 10 May 2023 15:56:35 +0000
Message-ID: <230881.rc1190116001@nixpkgs.nixlore.dev>
In-Reply-To: <230881.rc1189397718@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev> <230881.rc1189397718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#discussion_r1190116001
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -16,138 +16,40 @@
>  , fftwFloat
>  , buildTests ? false
>  , buildBenchmarks ? false
> +, gpuTargets ? [

Oh, I was originally going to, but there was [a comment](https://github.com/NixOS/nixpkgs/blob/f4aa6afa5f934ece2d1eb3157e392d056be01617/pkgs/development/compilers/hip/default.nix#L165-L166) mentioning that we can't use it for all projects. Do we still want to do that anyway? I was thinking that we'd just have to update this list on every update.
