From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Sun, 04 Dec 2022 22:24:51 +0000
Message-ID: <191698.rc1039040094@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1039037975@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1039037975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1039040094
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/python.nix b/pkgs/development/tools/clang-tools/python.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/share
> +    lndir -silent "$clang_unwrapped_python/share" "$out/share"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = clang-unwrapped.meta // {
> +    description = "Standalone Python scripts provided by Clang";

The `homepage` attribute is inherited from `clang-unwrapped.meta`.

`clang-tools` and `clang-tools-python` are merely wrappers to the corresponding files provided by the `clang-unwrapped` package, so the homepage should be the same.
