From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 02:14:56 +0000
Message-ID: <207764.rc1057030110@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057019612@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057030110
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18071,7 +18071,8 @@ with pkgs;
>      shards;
>  
>    shellcheck = callPackage ../development/tools/shellcheck {
> -    inherit (__splicedPackages.haskellPackages) ShellCheck;
> +    # inherit (__splicedPackages.haskellPackages) ShellCheck;
> +    ShellCheck = __splicedPackages.haskellPackages.ShellCheck_0_9_0;

It used to be that `shellcheck` was always the newest version but that override was dropped for some reason. (IIRC it was somewhere in the haskell tooling outside this repo)

> Is there some reason you think that ShellCheck should be "special" in this regard, and have the top-level package be the latest version (as opposed to whatever version is in the LTS)?

TBH I think this is looking at it wrong. LTS tracking is only relevant because this happens to be written in haskell which is a detail users most likely don't care about. Is there a reason to not have the newest version of this  tool? 

I did the same PR a year ago: https://github.com/NixOS/nixpkgs/pull/147780

>  It generally creates more work for the Haskell team to have packages tracking a version not in the LTS ...

Is there any way to have `pkgs.shellcheck` be independent of `haskellPackages`, e.g switch to using a FOD for the deps?
