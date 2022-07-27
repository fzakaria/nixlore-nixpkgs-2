From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Wed, 27 Jul 2022 00:49:21 +0000
Message-ID: <182551.rc930524851@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928134334@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r930524851
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-pmh73rBRLRpHy0uNgiAM9Y04GGEhEbR5M13oTf1kOYI=";
> +  };
> +  sourceRoot = "source/src";
> +
> +  patches = [
> +    # Fixes missing target SPIRV-Tools-opt
> +    ./cmakelists.patch
> +    # Load models from $out/share/models instead of $out/bin

My instinct was to suggest `$out/libexec`, but that’s not good either. Maybe `$out/opt` is the least bad solution considering that it’s mixing data with binaries. I’d say go with that for now.
