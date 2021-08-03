From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Tue, 03 Aug 2021 22:42:44 +0000
Message-ID: <132597.rc682149455@nixpkgs.nixlore.dev>
In-Reply-To: <132597.rc682119107@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.rc682119107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682149455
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

Maybe it still works because boost is always used in `buildInputs`, which is the one attribute where a spliced package produces the same result as a non-spliced one.
It will break if it occurs as a dependency with a different [role](https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies). This is extremely rare for boost, if not always wrong. I've found one weird example, `pkgs/applications/science/electronics/horizon-eda/default.nix` but I doubt its correctness. One example after looking way too hard, like 40% of usages. It might be ok to break.
