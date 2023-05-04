From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Even more more vulkan updates
Date: Thu, 04 May 2023 06:38:50 +0000
Message-ID: <229749.rc1184596225@nixpkgs.nixlore.dev>
In-Reply-To: <229749.rc1184407377@nixpkgs.nixlore.dev>
References: <229749@nixpkgs.nixlore.dev> <229749.rc1184407377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229749#discussion_r1184596225
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -13,13 +13,30 @@
> [...]
>    robin-hood-hashing = callPackage ./robin-hood-hashing.nix {};
> +
> +  # Current VVL version requires a newer spirv-headers than the latest release tag.
> +  # This should hopefully not be too common and the override should be removed after
> +  # the next SPIRV headers release.
> +  # FIXME: if this ever becomes common, figure out a way to pull revisions directly
> +  # from upstream known-good.json
> +  spirv-headers' = spirv-headers.overrideAttrs(_: {

It's not just a Nintendo emulator, it's entirely possible for those extensions to be used by other things as well, e.g. DXVK. It may be a better idea to build the validation layers and other development tools with the SDK versions of everything, but use the latest headers and loader by default.
