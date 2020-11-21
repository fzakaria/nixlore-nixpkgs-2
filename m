From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Sat, 21 Nov 2020 02:35:08 +0000
Message-ID: <104377.rc528057277@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc527671928@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc527671928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r528057277
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  #
> +  # Upstream issue: https://github.com/microsoft/DirectXShaderCompiler/issues/3276
> +  #
> +  # The following is based on the CI script:
> +  # https://github.com/microsoft/DirectXShaderCompiler/blob/master/appveyor.yml#L63-L66
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mv bin/dxc* "$out/bin/"

> using install you don't need mkdir.

but I've already written `mkdir`...

> and you can make sure the permission are correct

I should hope that the build system has already done that, writing them myself here would just be repeating that.

Besides, install has poor support for copying directories recursively (as used with the "include" directory)

I'll make the change if you both insist.
