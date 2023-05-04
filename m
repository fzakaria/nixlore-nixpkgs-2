From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging] vulkan-sdk: versioning
Date: Thu, 04 May 2023 13:12:56 +0000
Message-ID: <229897.rc1184996523@nixpkgs.nixlore.dev>
In-Reply-To: <229897.patch.651f586c5ac8@nixpkgs.nixlore.dev>
References: <229897@nixpkgs.nixlore.dev> <229897.patch.651f586c5ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897#discussion_r1184996523
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24250,15 +24241,18 @@ with pkgs;
> [...]
> -  vulkan-loader = callPackage ../development/libraries/vulkan-loader { inherit (darwin) moltenvk; };
> -  vulkan-tools = callPackage ../tools/graphics/vulkan-tools {
> -    inherit (darwin) moltenvk;
> -    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
> -  };
> -  vulkan-tools-lunarg = callPackage ../tools/graphics/vulkan-tools-lunarg { };
> -  vulkan-validation-layers = callPackage ../development/tools/vulkan-validation-layers { };
> +  vulkanPackages_sdk = recurseIntoAttrs (import ../development/vulkan {

In this case, that we have all the packages inherited, should I use `dontRecurseIntoAttrs` instead?
