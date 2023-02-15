From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slop: fix build
Date: Wed, 15 Feb 2023 01:06:58 +0000
Message-ID: <216371.rc1106545361@nixpkgs.nixlore.dev>
In-Reply-To: <216371.patch.dbed3a071fe8@nixpkgs.nixlore.dev>
References: <216371@nixpkgs.nixlore.dev> <216371.patch.dbed3a071fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216371#discussion_r1106545361
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/slop/default.nix b/pkgs/tools/misc/slop/default.nix
> @@ -25,6 +26,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-LdBQxw8K8WWSfm4E2QpK4GYTuYvI+FX5gLOouVFSU/U=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "workaround-for-missing-glew-shared-library-at-link-time.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/naelstrof/slop/pull/135.patch";

PRs can be updated over time, just point directly to the commit: https://github.com/naelstrof/slop/commit/811b7e44648b9dd6c1da1554e70298cf4157e5fe.patch

And better add a comment containing the PR title and link.
