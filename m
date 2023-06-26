From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Mon, 26 Jun 2023 10:34:50 +0000
Message-ID: <235230.rc1241978689@nixpkgs.nixlore.dev>
In-Reply-To: <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev> <235230.patch.a364aea0f38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#discussion_r1241978689
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -403,6 +404,15 @@ rec {
> [...]
> +    assert ((components.kernel == kernels.ghcjs) != (components.cpu == cpuTypes.javascript))
> +           -> throw "cpu==\"javascript\" and kernel==\"ghcjs\" are valid only with each other; you attempted to use cpu==\"${components.cpu.name}\" with kernel==\"${components.kernel.name}\"";
> +    assert !(lib.elem components.kernel.name (components.abi.kernels or [ components.kernel.name ])) && !(isVc4 components)
> +            -> throw "kernel ${components.kernel.name} does not allow abi ${components.abi.name}";
> +    assert !(isVc4 components -> (with components; vendor.name == "" && kernel.name == "" && abi.name == "elf"))
> +            -> throw (with components; "Broadcom VC4 CPUs may be used only in the grandfathered nonstandard triple `vc4-elf`; you tried to create ${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}");
> +    assert !(isJavaScript components -> (with components; (vendor.name == "unknown" || vendor.name == "") && kernel == kernels.ghcjs && abi == abis.unknown))
> +            -> throw (with components; "The special `javascript` \"cpu\" may be used only in the grandfathered nonstandard triple `javascript-unknown-ghcjs`; you tried to create ${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}");

Please use `''`
