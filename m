From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 8.0.1 -> 9.0.0
Date: Mon, 22 May 2023 19:44:58 +0000
Message-ID: <233443.rc1200972964@nixpkgs.nixlore.dev>
In-Reply-To: <233443.rc1200855081@nixpkgs.nixlore.dev>
References: <233443@nixpkgs.nixlore.dev> <233443.rc1200855081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233443#discussion_r1200972964
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -2,26 +2,26 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    # SIMD tests are only executed on platforms that support all
> -  # required processor features (e.g. SSE3, SSSE3, SSE4.1 and SSE4.2 on x86_64):
> -  # https://github.com/bytecodealliance/wasmtime/blob/207cd1ce15ecc504dafaec490c5eae801cac4691/cranelift/codegen/src/isa/x64/mod.rs#L228
> -  doCheck = with stdenv.buildPlatform; (isx86_64 -> sse3Support && ssse3Support && sse4_1Support && sse4_2Support);
> +  # required processor features (e.g. SSE3, SSSE3 and SSE4.1 on x86_64):
> +  # https://github.com/bytecodealliance/wasmtime/blob/v9.0.0/cranelift/codegen/src/isa/x64/mod.rs#L220

I updated it because the condition changed, SSE4.2 is no more needed.
