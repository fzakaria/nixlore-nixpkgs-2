From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.40.0 -> 1.44.0
Date: Wed, 05 Jul 2023 12:40:40 +0000
Message-ID: <241654.rc1253049772@nixpkgs.nixlore.dev>
In-Reply-To: <241654.patch.b6465c84a13a@nixpkgs.nixlore.dev>
References: <241654@nixpkgs.nixlore.dev> <241654.patch.b6465c84a13a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241654#discussion_r1253049772
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -53,7 +53,18 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace test/Dialect/FIRRTL/Reduction/node-symbol-remover.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/Dialect/FIRRTL/Reduction/port-pruner.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/Dialect/HW/Reduction/hw-constantifier.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/Dialect/HW/Reduction/hw-module-externalizer.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/Dialect/HW/Reduction/hw-operand-forwarder.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/circt-reduce/canonicalize-reduction.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/circt-reduce/cse-reduction.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"
> +    substituteInPlace test/circt-reduce/operation-pruner.mlir --replace "/usr/bin/env" "${prev.coreutils}/bin/env"

```suggestion
    find ./test -name '*.mlir' -exec sed -i 's|/usr/bin/env|${coreutils}/bin/env|g' {} \;
```
