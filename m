From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Mon, 25 Jul 2022 18:51:03 +0000
Message-ID: <182551.rc929195672@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928134334@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r929195672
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

I do agree it's a bit hackish, although I'm not sure of a better solution without patching the source. I'd say a comment explaining the workaround would suffice. Maybe `$out/lib` would be a better directory than `$out/opt`?

As you said though, I definitely do think upstreaming a proper patch would be the best move here. If a PR were to be made we could just `fetchpatch` it until its merged.
