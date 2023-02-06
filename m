From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: init at 1.29.0
Date: Mon, 06 Feb 2023 04:33:16 +0000
Message-ID: <214870.rc1096935570@nixpkgs.nixlore.dev>
In-Reply-To: <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
References: <214870@nixpkgs.nixlore.dev> <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214870#discussion_r1096935570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      "-DLLVM_ENABLE_PROJECTS=mlir"
> +      "-DLLVM_EXTERNAL_PROJECTS=circt"
> +      "-DLLVM_EXTERNAL_CIRCT_SOURCE_DIR=.."
> +      "-DCIRCT_LLHD_SIM_ENABLED=OFF"
> +    ];
> +
> +    preConfigure = ''
> +      substituteInPlace test/circt-reduce/test/annotation-remover.mlir --replace "/usr/bin/env" "${coreutils}/bin/env"

use `patchShebangs`
