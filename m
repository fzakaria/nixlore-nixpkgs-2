From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Fri, 29 Jul 2022 21:49:50 +0000
Message-ID: <182551.rc933636737@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928139897@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928139897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r933636737
X-GitHub-Login: reckenrode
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

Does this need to add `$out/share` to the `mkdir` on line 42?
