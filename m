From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 02 Mar 2024 04:37:57 +0000
Message-ID: <190129.rc1509884242@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1509873176@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1509873176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1509884242
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -35,6 +35,8 @@ in
>    inherit systemToDotnetRid;
>  
>    combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
> +
> +  dotnet_8 = recurseIntoAttrs (callPackage ./8 {});

I do agree, but I'd like to find a scheme that works for both binary and source distributions.

I'll probably do another pass on #286134 once this is in, but with something other than `dotnetPackages_8`.

Also, once this change is in hydra, I'd be more comfortable pointing some of the existing attributes (e.g. `dotnet-sdk_8` to it.
