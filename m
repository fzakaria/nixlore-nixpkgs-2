From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:23:24 +0000
Message-ID: <224848.rc1158924801@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158924801
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> +{ stdenv
> +, autoAddOpenGLRunpathHook
> +, fetchFromGitHub
> +, cmake
> +, pkgs
> +, tree
> +, cudaArch ? 61

It would seem that upstream accepts a semicolon-separated list of architectures: https://github.com/xmrig/xmrig-cuda/blob/f04d875daffc1725e60511fff609ab19555c7a84/cmake/CUDA.cmake#L52

Also, can move this down to the `let ... in` and use the default list of architectures from `cudaPackages.cudaFlags`.
Here's an example of generating a semicolon-separated list of architectures, represented as double digit numbers without any periods: https://github.com/NixOS/nixpkgs/blob/6ed024336b9f28e05dda6b2102effad0d717a30c/pkgs/development/libraries/science/math/faiss/default.nix#L101

Again, I know it's not ideal, but it's what we have right now
