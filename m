From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 18:00:00 +0000
Message-ID: <178397.rc904082213@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904082213
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  sourceRoot = ".";
> +
> +  runtimeDependencies = [
> +    cudaPackages.tensorrt
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cudatoolkit

I assume these are for autopatchelf. Move to `buildInputs`.

`propagatedBuildInputs` are really only used for python packages and largely because they don't have headers where we could write the rpaths; we avoid `propagatedBuildInputs`, because one can soon  shoot one's feet with multiple instances of the same package, especially when they're as obscure and heavy as cuda/cudnn
