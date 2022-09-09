From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: move generateOptparseApplicativeCompletions into pkg sets for cross support
Date: Fri, 09 Sep 2022 19:12:49 +0000
Message-ID: <190536.rc967390099@nixpkgs.nixlore.dev>
In-Reply-To: <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
References: <190536@nixpkgs.nixlore.dev> <190536.patch.68df602a246b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190536#discussion_r967390099
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -418,23 +418,14 @@ rec {
>          builtins.listToAttrs (map toKeyVal haskellPaths);
>  
>    addOptparseApplicativeCompletionScripts = exeName: pkg:
> -    builtins.trace "addOptparseApplicativeCompletionScripts is deprecated in favor of generateOptparseApplicativeCompletion. Please change ${pkg.name} to use the latter or its plural form."
> -    (generateOptparseApplicativeCompletion exeName pkg);
> +    lib.warn "addOptparseApplicativeCompletionScripts is deprecated in favor of haskellPackages.generateOptparseApplicativeCompletions. Please change ${pkg.name} to use the latter and make sure it uses its matching haskell.packages set!"
> +    (__generateOptparseApplicativeCompletion exeName pkg);

I don't feel strongly about this, but maybe we could just remove this function?  It has been here and been deprecated for quite a long time, right?

I can't ever recall seeing this in the wild.
