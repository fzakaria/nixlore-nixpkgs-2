From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 01:42:19 +0000
Message-ID: <168748.rc851571205@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851566526@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851566526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851571205
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +22,48 @@
> [...]
> +    autoAddOpenGLRunpathHook
> +  ];
>  
> -  # Some cuDNN libraries depend on things in cudatoolkit, eg.
> -  # libcudnn_ops_infer.so.8 tries to load libcublas.so.11. So we need to patch
> -  # cudatoolkit into RPATH. See also https://github.com/NixOS/nixpkgs/blob/88a2ad974692a5c3638fcdc2c772e5770f3f7b21/pkgs/development/python-modules/jaxlib/bin.nix#L78-L98.
> +  # Used by autoPatchelfHook
> +  buildInputs = builtins.map lib.getLib [

libcudnn_ops_infer.so.8 may not be in DT_NEEDED/picked up by autoPatchelfHook.
