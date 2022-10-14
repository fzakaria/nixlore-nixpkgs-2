From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] Improve c-ares packaging
Date: Fri, 14 Oct 2022 17:52:57 +0000
Message-ID: <191135.rc995999582@nixpkgs.nixlore.dev>
In-Reply-To: <191135.patch.e0d89909382d@nixpkgs.nixlore.dev>
References: <191135@nixpkgs.nixlore.dev> <191135.patch.e0d89909382d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191135#discussion_r995999582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18032,7 +18032,13 @@ with pkgs;
>  
>    bzrtp = callPackage ../development/libraries/bzrtp { };
>  
> -  c-ares = callPackage ../development/libraries/c-ares { };
> +  c-ares = callPackage ../development/libraries/c-ares {
> +    inherit (buildPackages) cmake;

We should do this more often to fix cross builds.
