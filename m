From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 24 Jul 2023 23:02:05 +0000
Message-ID: <243777.rc1272838863@nixpkgs.nixlore.dev>
In-Reply-To: <243777.patch.bc65031eba8f@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev> <243777.patch.bc65031eba8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#discussion_r1272838863
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -111,6 +111,11 @@ in stdenv.mkDerivation {
>    # making the build fail, as that path does not exist
>    dontFixCmake = true;
>  
> +  postPatch =  ''
> +    substituteInPlace     externals/Vulkan-Headers/CMakeLists.txt \
> +      --replace "add_library(Vulkan::Headers ALIAS Vulkan-Headers)" ""

This is a submodule checkout of the upstream Vulkan-Headers repo, right? If `YUZU_USE_EXTERNAL_VULKAN_HEADERS=ON` is set, why do we need to mess with it at all?
