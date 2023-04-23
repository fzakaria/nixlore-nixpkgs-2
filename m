From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Sun, 23 Apr 2023 22:13:19 +0000
Message-ID: <219815.rc1174660455@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1174656981@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1174656981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1174660455
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +  buildInputs = [ torch ] ++ lib.optionals cudaSupport [ cuda-redist ];
> +
> +  nativeCheckInputs = [ pytestCheckHook torchvision lmdb onnx onnxruntime scipy pyturbojpeg tifffile ];
> +
> +  propagatedBuildInputs = [
> +    torch
> +    opencv4
> +    yapf

yapf is listed as runtime dependency 
https://github.com/open-mmlab/mmcv/blob/v1.7.1/requirements/runtime.txt#L7
derivation fails to build without it
