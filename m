From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangohud: add bitness suffix to layer name
Date: Sun, 14 May 2023 17:36:18 +0000
Message-ID: <231874.rc1193183649@nixpkgs.nixlore.dev>
In-Reply-To: <231874.rc1193175850@nixpkgs.nixlore.dev>
References: <231874@nixpkgs.nixlore.dev> <231874.rc1193175850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231874#discussion_r1193183649
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -194,16 +195,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    };
> +    layerPlatform = archMap."${stdenv.hostPlatform.system}" or null;
> +    # We need to give the different layers separate names or else the loader
> +    # might try the 32-bit one first, fail and not attempt to load the 64-bit
> +    # layer under the same name.
> +  in lib.optionalString (layerPlatform != null) ''
> +    substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
> +      --replace "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"

Right now our current build isn't even supporting mixed 32bit & 64bit mangoapp (and I don't think upstream does either). Since it runs in a separate process, there's no need to have a 32bit build for overlaying 32bit games (on a 64bit system).
