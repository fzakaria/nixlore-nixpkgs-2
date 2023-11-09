From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Thu, 09 Nov 2023 00:10:56 +0000
Message-ID: <254172.rc1387331955@nixpkgs.nixlore.dev>
In-Reply-To: <254172.patch.fa321422b0b7@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev> <254172.patch.fa321422b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#discussion_r1387331955
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -207,6 +207,8 @@ checkout_ref(){
>  
>  # Update submodules
>  init_submodules(){
> +    [[ -z "$deepClone" ]] && [[ -z "$leaveDotGit" ]] && \
> +    clean_git submodule update --init --recursive -j ${NIX_BUILD_CORES:-1} --progress --depth 1 || \

```suggestion
    # shallow with leaveDotGit will change hashes
    [[ -z "$deepClone" ]] && [[ -z "$leaveDotGit" ]] && \
    clean_git submodule update --init --recursive -j ${NIX_BUILD_CORES:-1} --progress --depth 1 || \
```
