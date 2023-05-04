From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Even more more vulkan updates
Date: Thu, 04 May 2023 06:44:02 +0000
Message-ID: <229749.rc1184600908@nixpkgs.nixlore.dev>
In-Reply-To: <229749.rc1184407377@nixpkgs.nixlore.dev>
References: <229749@nixpkgs.nixlore.dev> <229749.rc1184407377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229749#discussion_r1184600908
X-GitHub-Login: Ralith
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

It's *possible* for stuff to use bleeding edge interfaces, yeah, but quite rare for people to front run the SDK in my experience. Stable nixpkgs will inevitably lag regardless; better that it lag at a well-defined, supported point.
