From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Mon, 08 Nov 2021 10:29:06 +0000
Message-ID: <135881.rc744590782@nixpkgs.nixlore.dev>
In-Reply-To: <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r744590782
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -112,6 +114,12 @@ init_remote(){
>      local url=$1
>      clean_git init --initial-branch=master
>      clean_git remote add origin "$url"
> +    if [ -n "$sparseCheckout" ]
> +    then
> +        git config remote.origin.partialclonefilter "blob:none"
> +        git sparse-checkout init
> +        echo "$sparseCheckout" > .git/info/sparse-checkout

Did you consider using `git sparse-checkout set --stdin`?
