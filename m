From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Tue, 08 Mar 2022 11:35:38 +0000
Message-ID: <161052.rc821578877@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.498e03e1cbfd@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.498e03e1cbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r821578877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1032,7 +1032,9 @@ with pkgs;
>  
>    weidu = callPackage ../tools/games/weidu { };
>  
> -  weylus = callPackage ../applications/graphics/weylus { };
> +  weylus = callPackage ../applications/graphics/weylus  {
> +    inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa;

```suggestion
    inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa VideoToolbox;
```
