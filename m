From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Wed, 01 Sep 2021 18:33:34 +0000
Message-ID: <136402.rc700466201@nixpkgs.nixlore.dev>
In-Reply-To: <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r700466201
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -124,12 +126,16 @@ self = stdenv.mkDerivation {
> [...]
> +    "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
>    ];
>  
>    buildInputs = with xorg; [
>      expat llvmPackages.libllvm libglvnd xorgproto
>      libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
> -    libffi libvdpau libelf libXvMC
> +    libffi libvdpau libelf libXvMC libclc llvmPackages.clang llvmPackages.clang-unwrapped

I think we should only add them with `enableOpenCL` enabled for now (to avoid accidentally depending on them after Mesa updates and to "document" this).
