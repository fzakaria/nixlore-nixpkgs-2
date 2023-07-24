From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 24 Jul 2023 23:31:30 +0000
Message-ID: <243777.rc1272852968@nixpkgs.nixlore.dev>
In-Reply-To: <243777.rc1272838863@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev> <243777.rc1272838863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#discussion_r1272852968
X-GitHub-Login: PedroHLC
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

Humm, the way vulkan works, one should be able to connect an application with an outdated loader/driver that does not provide a specific extension or api-level. But I imagine in compilation-time the same does not apply, since the symbol will be MIA gcc should fail.
