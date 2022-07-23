From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 15:18:32 +0000
Message-ID: <182551.rc928134334@nixpkgs.nixlore.dev>
In-Reply-To: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928134334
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

I think it'd be better to install the executable  to `$out/opt` instead, and symlink the models to the same directory. Then you could create a symlink from the binary in `$out/opt` to `$out/bin`. 

Just to avoid maintaining another patch.
