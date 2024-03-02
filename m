From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 02 Mar 2024 03:05:27 +0000
Message-ID: <190129.rc1509873176@nixpkgs.nixlore.dev>
In-Reply-To: <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1509873176
X-GitHub-Login: GGG-KILLER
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

Not sure how I feel about `dotnetPackages.dotnet_8.sdk`, feels like too much nesting imo, maybe add this to `all-packages.nix`?

cc: @mdarocha
