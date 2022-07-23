From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 14:52:22 +0000
Message-ID: <182551.rc928131824@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928129260@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928129260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928131824
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ]
> +    ++ lib.optional (!stdenv.isDarwin) libgcc;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    install -Dm555 waifu2x-ncnn-vulkan $out/bin/
> +    cp -r ${src}/models $out/share
> +  '';

Done, also added that for `realesrgan-ncnn-vulkan`.
