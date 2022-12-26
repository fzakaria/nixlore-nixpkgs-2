From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 11:11:44 +0000
Message-ID: <207764.rc1057195901@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057019612@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057195901
X-GitHub-Login: maralorn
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

> It used to be that `shellcheck` was always the newest version but that override was dropped for some reason. (IIRC it was somewhere in the haskell tooling outside this repo)

Those overrides actually exist within nixpkgs and I cleaned them up a while ago. Not sure if shellcheck was in there at that point. Maybe we can introduce a policy that any maintainer of a package is allowed to enter their package there (with a comment).
