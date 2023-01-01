From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 17:30:32 +0000
Message-ID: <158486.rc1059778057@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc1059689988@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc1059689988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059778057
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -20,40 +20,51 @@ rec {
> [...]
> +    in
> +    { name
> +    , contents ? [ ]
> +    , diskSize ? 1024
> +    , runScript ? "#!${stdenv.shell}\nexec /bin/sh"
> +    , runAsRoot ? null
> +    , memSize ? 512
> +    , singularity ? defaultSingularity

The defaultSingularity here is to avoid infinite recursion.

If applying the suggestions, the infinite-recursion error will occur:

```
nix-repl> pkgs.singularity-tools.buildImage { name = "hi"; }
error: infinite recursion encountered

       at /run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_optparse/pkgs/build-support/singularity-tools/default.nix:46:21:

           45|     , memSize ? 512
           46|     , singularity ? singularity
             |                     ^
           47|     }:
«derivation 
```
