From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Sun, 06 Dec 2020 08:34:59 +0000
Message-ID: <105998.rc536988374@nixpkgs.nixlore.dev>
In-Reply-To: <105998.patch.e6f8de657bfd@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev> <105998.patch.e6f8de657bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#discussion_r536988374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -283,6 +285,11 @@ clone_user_rev() {
>      local url="$2"
>      local rev="${3:-HEAD}"
>  
> +    if [ -n "$fetchLFS" ]; then
> +        HOME=$TMPDIR
> +        git lfs install

What does this do?
