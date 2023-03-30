From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Thu, 30 Mar 2023 14:45:59 +0000
Message-ID: <219815.rc1153376830@nixpkgs.nixlore.dev>
In-Reply-To: <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1153376830
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ++ lib.optionals cudaSupport [ cuda-native-redist ];
> +
> +
> +  buildInputs = [ torch torchvision ] ++ lib.optionals cudaSupport [ cuda-redist ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ lmdb onnx onnxruntime scipy pyturbojpeg tifffile ];

These should almost certainly be moved to `nativeCheckInputs`.
