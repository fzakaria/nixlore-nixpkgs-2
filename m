From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Tue, 27 Dec 2022 21:42:47 +0000
Message-ID: <207764.rc1057927614@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057019612@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057927614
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

You have proven enough nix knowledge to be fully qualified for a maintainership. Deep Haskell knowledge is rarely required and if it is, you can always ask in #haskell:nixos.org.
