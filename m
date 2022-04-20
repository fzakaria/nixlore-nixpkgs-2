From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Wed, 20 Apr 2022 18:36:54 +0000
Message-ID: <121015.rc854443307@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc854056492@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc854056492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r854443307
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -77,7 +77,7 @@ where the builder can do anything it wants, but typically starts with
>  source $stdenv/setup
>  ```
>  
> -to let `stdenv` set up the environment (e.g., process the `buildInputs`). If you want, you can still use `stdenv`’s generic builder:
> +to let `stdenv` set up the environment (e.g. by resetting `PATH` and populating it from `buildInputs`). If you want, you can still use `stdenv`’s generic builder:

Can you point to the implementation to show what you mean?

It [resets `PATH`](https://github.com/NixOS/nixpkgs/blob/8d83fa4198313a3f0ec1d521b37ea52477e26c8c/pkgs/stdenv/generic/setup.sh#L274-L275), [possibly has some dead code](https://github.com/NixOS/nixpkgs/blob/8d83fa4198313a3f0ec1d521b37ea52477e26c8c/pkgs/stdenv/generic/setup.sh#L306-L309) in between, and then does some [deep black magic](https://github.com/NixOS/nixpkgs/blob/8d83fa4198313a3f0ec1d521b37ea52477e26c8c/pkgs/stdenv/generic/setup.sh#L471-L503) by @Ericson2314 to set up all dependencies. All the `*Inputs` varibles seem to come from [here](https://github.com/NixOS/nixpkgs/blob/8d83fa4198313a3f0ec1d521b37ea52477e26c8c/pkgs/stdenv/generic/default.nix#L131-L132), but there is at least another layer around it where users of `stdenv.mkDerivation` actually specify `buildInputs` and friends, but at that point I can't follow any more.
