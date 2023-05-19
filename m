From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: run tests depending on the platform features
Date: Fri, 19 May 2023 11:44:50 +0000
Message-ID: <230923.rc1198868941@nixpkgs.nixlore.dev>
In-Reply-To: <230923.patch.e5ec4eb6c59c@nixpkgs.nixlore.dev>
References: <230923@nixpkgs.nixlore.dev> <230923.patch.e5ec4eb6c59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230923#discussion_r1198868941
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -14,23 +14,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  ];
> +  # SIMD tests are only executed on platforms that support all
> +  # required processor features (SSE3, SSSE3, SSE4.1 and SSE4.2):
> +  # https://github.com/bytecodealliance/wasmtime/blob/207cd1ce15ecc504dafaec490c5eae801cac4691/cranelift/codegen/src/isa/x64/mod.rs#L228
> +  doCheck = with stdenv;
> +    ((buildPlatform == hostPlatform) && (with buildPlatform;
> +      (!isx86_64
> +        || (sse3Support && ssse3Support && sse4_1Support && sse4_2Support))));

This is probably clearer when expressed as an implication:

```nix
        (isx86_64 -> sse3Support && ssse3Support && sse4_1Support && sse4_2Support)
```
