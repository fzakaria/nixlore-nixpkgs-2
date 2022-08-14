From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 18:50:50 +0000
Message-ID: <186643.rc945329037@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945329037
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    libpng
> +    zlib
> +    protobuf
> +    howard-hinnant-date
> +    nlohmann_json
> +    boost
> +    oneDNN
> +    gtest

I wonder if this should be in `nativeBuildInputs` instead, the binaries generated with it should only get executed on the host compiling the package. It might break cross compilation otherwise, although I'm not entirely sure it's the case here.

You could test if cross compiling works with the following:
```shell
~/nixpkgs $ nix build -Lf . pkgsCross.aarch64-multiplatform.onnxruntime
```
