From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mangohud: 0.6.8 -> 0.6.9
Date: Fri, 14 Apr 2023 16:17:24 +0000
Message-ID: <226170.rc1167039333@nixpkgs.nixlore.dev>
In-Reply-To: <226170.patch.332d775c5337@nixpkgs.nixlore.dev>
References: <226170@nixpkgs.nixlore.dev> <226170.patch.332d775c5337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226170#discussion_r1167039333
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -100,13 +80,15 @@ in stdenv.mkDerivation rec {
> [...]
> -  env.NIX_CFLAGS_COMPILE = "-I${vulkan-headers.src}/include";
> -
>    patches = [
> +    # Add @libraryPath@ template variable to fix loading the preload
> +    # library and @dataPath@ to support overlaying Vulkan apps without
> +    # requiring MangoHud to be installed
> +    ./preload-nix-workaround.patch
> +

I based this new approach around the same thing we're doing for gamemode: https://github.com/NixOS/nixpkgs/blob/2ba48cc8dee2249526efeda1d2c629a2ec625229/pkgs/tools/games/gamemode/default.nix#L33-L34
