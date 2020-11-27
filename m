From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Fri, 27 Nov 2020 08:10:13 +0000
Message-ID: <104377.rc531439570@nixpkgs.nixlore.dev>
In-Reply-To: <104377.rc527671928@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev> <104377.rc527671928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#discussion_r531439570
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

There is one binary and one symlink to it, but I don't want to write the names in the nix expression as it makes it all more brittle (especially since the binary includes the version number).
