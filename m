From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 16:16:46 +0000
Message-ID: <182551.rc928139897@nixpkgs.nixlore.dev>
In-Reply-To: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928139897
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/opt
> +    install -Dm555 realcugan-ncnn-vulkan $out/bin/
> +    cp -r ${src}/models/models-se $out/opt
> +    cp -r ${src}/models/models-nose $out/opt
> +    ln -s $out/opt/models-se $out/bin
> +    ln -s $out/opt/models-nose $out/bin

```suggestion
    # The models are expected to be next to the executable, so symlink the binary as to not pollute `$out/bin`.
    install -Dm755 realcugan-ncnn-vulkan $out/opt
    ln -s $out/opt/realcugan-ncnn-vulkan $out/bin
    cp -r ./models $out/share
    ln -s $out/share/models/* $out/opt
```
