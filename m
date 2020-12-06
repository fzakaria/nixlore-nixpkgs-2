From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Sun, 06 Dec 2020 17:03:52 +0000
Message-ID: <105998.rc537081006@nixpkgs.nixlore.dev>
In-Reply-To: <105998.rc536988374@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev> <105998.rc536988374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#discussion_r537081006
X-GitHub-Login: jonringer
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

It will essentially add this:
```
# ~/.config/git/config
[filter "lfs"]
	clean = "git-lfs clean -- %f"
	process = "git-lfs filter-process"
	required = true
	smudge = "git-lfs smudge -- %f"
```
Which changes the behavior of git to substitute the git lfs pointer files to lfs files.
