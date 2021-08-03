From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Tue, 03 Aug 2021 21:57:42 +0000
Message-ID: <132597.rc682129574@nixpkgs.nixlore.dev>
In-Reply-To: <132597.rc682119107@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.rc682119107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682129574
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14815,22 +14815,25 @@ in
>  
>    boolstuff = callPackage ../development/libraries/boolstuff { };
>  
> -  boost155 = callPackage ../development/libraries/boost/1.55.nix { };
> -  boost159 = callPackage ../development/libraries/boost/1.59.nix { };
> +  inherit (callPackage ../development/libraries/boost { inherit (buildPackages) boost-build; })

It needs to mess with each package to do the splicing magic for cross compilation; the machinery that lets you use the same variable to represent multiple possible derivations, a different one of which is used in each of `buildInputs`, `nativeBuildInputs`, `deps${x}${y}`.

If you do this one level too soon, as you do here, the decision is made too soon, resulting in hard to understand cross breakage.
