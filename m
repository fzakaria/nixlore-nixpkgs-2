From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 01:16:15 +0000
Message-ID: <207764.rc1057019612@nixpkgs.nixlore.dev>
In-Reply-To: <207764@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057019612
X-GitHub-Login: cdepillabout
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

I don't necessarily want to argue against this change, but in the past we have generally only provided Haskell packages at the versions locked in the LTS release we are tracking.  We generally don't provide top-level packages for Haskell package versions that are newer than in LTS.

We have an open issue about this: https://github.com/NixOS/nixpkgs/issues/190542

Is there some reason you think that ShellCheck should be "special" in this regard, and have the top-level package be the latest version (as opposed to whatever version is in the LTS)?  It generally creates more work for the Haskell team to have packages tracking a version not in the LTS (not that this is a super-important reason).
