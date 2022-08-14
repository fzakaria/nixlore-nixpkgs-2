From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 14:34:43 +0000
Message-ID: <186643.rc945299522@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945299522
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/system-dnnl.diff?h=python-onnxruntime&id=0185531906bda3a9aba93bbb0f3dcfeb0ae671ad";
> +      sha256 = "sha256-58RBrQnAWNtc/1pmFs+PkZ6qCsL1LfMY3P0exMKzotA=";
> +    })
> +  ];
> +
> +  postPatch =
> +    let
> +      abseil = fetchurl {

I think it'd be better to add this to the `let ... in stdenv.mkDerivation` at line 25.
