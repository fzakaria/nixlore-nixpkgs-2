From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 22:10:23 +0000
Message-ID: <207764.rc1057353272@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057019612@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057353272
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

> Those overrides actually exist within nixpkgs

Oh, thanks. I had looked through haskell-modules history but I forgot about the scripts in maintainers.

> Not sure if shellcheck was in there at that point.

Looks like it was: bf3a3b62e4a98d3b721ff222d7a457e3c013aaf5

> Maybe we can introduce a policy that any maintainer of a package is allowed to enter their package there ...

I'm not maintaining it currently but if this approach makes things easier I can add myself. My haskell knowledge is rather limited so I probably won't be of much use if the package breaks in a non-trivial way.
