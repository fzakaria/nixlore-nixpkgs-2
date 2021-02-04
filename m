From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Thu, 04 Feb 2021 17:05:56 +0000
Message-ID: <98214.rc570393146@nixpkgs.nixlore.dev>
In-Reply-To: <98214.rc564707807@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev> <98214.rc564707807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#discussion_r570393146
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -73,6 +76,9 @@ let
>            find \( ${concatMapStringsSep " -or " (p: "-name '*.${p}'") (extensions ++ extraExtensions)} \) -exec cp -p --parents -t "$out" {} +
>            runHook postInstall
>          '';
> +
> +        # Retrieve the current package from the finished package set and try to build it
> +        passthru.tests.build = builtins.getAttr pname agdaPackages;

Come to think about it, I find this strange. All this does is to check whether the package builds. That should be covered by saying "ofborg build agdaPackages.mylibrary" shouldn't it?
