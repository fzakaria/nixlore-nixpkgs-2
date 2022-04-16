From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 04:54:27 +0000
Message-ID: <168748.rc851585973@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851566526@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851566526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851585973
X-GitHub-Login: SomeoneSerge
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

If you mean `getLib` - I think it ends up extracting the default outputs here, I just automatically repeated the pattern I saw somewhere in nixpkgs. It's not an entirely unreasonable safeguard for future though?
If the question is about the doings of autoPatchelfHook, then yes, there are two factors at play:

1. `autoPatchelf` needs to know in which paths to look for the libraries it finds missing, so we have tell about `gcc.cc`, etc
2. Samuel is correct, `libcudnn_ops_infer.so.8` is not part of NEEDED, which is why we also patch it below (that is more of a temporary measure though) so that autopatchelf knows to include (expanded) `$ORIGIN`
