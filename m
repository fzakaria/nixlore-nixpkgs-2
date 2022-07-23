From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 15:49:55 +0000
Message-ID: <182551.rc928137272@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928134334@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928137272
X-GitHub-Login: IvarWithoutBones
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

According to the patch used now I think the program expects them to be next to the executable, so `$out/opt`.
