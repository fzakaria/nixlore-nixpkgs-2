From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Fri, 28 Jul 2023 18:03:26 +0000
Message-ID: <243777.rc1277925552@nixpkgs.nixlore.dev>
In-Reply-To: <243777.rc1272838863@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev> <243777.rc1272838863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#discussion_r1277925552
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

> When cmake loads Vulkan that module is already defined, if I don't comment that line cmake complaints because the module is being redefined.

Hmm, it would be better to patch out their loading cmake modules from the vendored `externals/Vulkan-Headers` entirely.
