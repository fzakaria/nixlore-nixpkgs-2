From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 10:23:14 +0000
Message-ID: <137069.rc705195988@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.c29885ef82a6@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.c29885ef82a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705195988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1467,6 +1467,11 @@ in {
>  
>    ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
>  
> +  inherit (import ../development/python-modules/clang self)

As we want to get rid of multiple versions as soon as possible I don't think we should convert this into a common package definition. Just copy the current file and adjust it for the older version or only use overrideAttr if possible.

Also I am not sure if we even can/want to introduce multiple version of the same package.

/cc @dotlambda
