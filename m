From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Tue, 07 Nov 2023 23:50:30 +0000
Message-ID: <254172.rc1385749571@nixpkgs.nixlore.dev>
In-Reply-To: <254172.patch.fa321422b0b7@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev> <254172.patch.fa321422b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#discussion_r1385749571
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -328,7 +330,15 @@ clone_user_rev() {
> [...]
> +            if [ -d "$gitdir" ]; then
> +                # if `.git` is a directory (in the root of the repo),
> +                # make the content of it deterministic
> +                make_deterministic_repo "$(readlink -f "$gitdir")"
> +            else
> +                # if `.git` is a file (in a submodule),
> +                # get the path of the git directory by reading the file and make it deterministic
> +                make_deterministic_repo "$(dirname $gitdir)/$(cat $gitdir | awk '{ print $2 }')"

https://github.com/nixos/nixpkgs/commit/981754aba87cb66ed37485632e39235e7f6fe381

Needs rebase
