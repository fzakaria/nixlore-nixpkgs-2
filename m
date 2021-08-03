From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Tue, 03 Aug 2021 22:10:15 +0000
Message-ID: <132597.rc682135418@nixpkgs.nixlore.dev>
In-Reply-To: <132597.rc682119107@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.rc682119107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682135418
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

I probably did a terrible job trying to explain it. Thing is, it's underdocumented. The manual has this line

> To make this work, we “splice” together the six pkgsFooBar package sets and have callPackage actually take its arguments from that.

Which is hidden away in a cross-compilation section. This should also be part of the `callPackage` doc. Oh, which is never introduced.

I don't understand why it doesn't work for you. Maybe @Ericson2314 has experienced this?

`import` and many `callPackage` calls should work like it did before. That could be a way out.
