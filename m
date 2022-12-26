From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 02:24:44 +0000
Message-ID: <207764.rc1057032331@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057019612@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057032331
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

> Is there any way to have pkgs.shellcheck be independent of haskellPackages, e.g switch to using a FOD for the deps?

We unfortunately don't have any way of doing this for the Haskell stuff in Nixpkgs right now.  (Although I agree this would potentially be a better solution for a package like shellcheck.  The top-level `purescript` package is somewhat similar, and if you take a look at the derivation you'll see that we're distributing patchelf'd binaries, instead of building from source.)

> Is there a reason to not have the newest version of this tool?

It causes slightly more work for the Haskell maintainers here in Nixpkgs.  When a new version of ShellCheck is released (like 0.9.1), `haskellPackages.ShellCheck_0_9_0` will no longer be available (instead we'll only have `haskellPackages.ShellCheck_0_9_1`), and one of us will have to manually update the reference here in `all-packages.nix`.  It creates extra work for us.

Not that I think that is necessarily a reason to prevent this PR from being merged in.
