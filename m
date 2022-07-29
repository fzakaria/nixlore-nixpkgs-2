From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Fri, 29 Jul 2022 21:47:24 +0000
Message-ID: <182551.rc933635636@nixpkgs.nixlore.dev>
In-Reply-To: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r933635636
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/bin $out/opt
> +    install -Dm555 waifu2x-ncnn-vulkan $out/bin/
> +    cp -r ${src}/models/models-cunet $out/opt
> +    cp -r ${src}/models/models-upconv_7_anime_style_art_rgb $out/opt
> +    cp -r ${src}/models/models-upconv_7_photo $out/opt
> +    ln -s $out/opt/models-cunet $out/bin
> +    ln -s $out/opt/models-upconv_7_anime_style_art_rgb $out/bin
> +    ln -s $out/opt/models-upconv_7_photo $out/bin

```suggestion
    # The models are expected to be next to the executable, so symlink the binary as to not pollute `$out/bin`.
    mkdir -p $out/bin $out/opt $out/share
    install -Dm755 waifu2x-ncnn-vulkan $out/opt
    ln -s $out/opt/models-cunet $out/bin
    cp -r ./models $out/share
    ln -s $out/share/models/* $out/bin
```
