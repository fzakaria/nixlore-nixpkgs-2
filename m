From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Sun, 17 Jan 2021 19:47:44 +0000
Message-ID: <109571.rc559229228@nixpkgs.nixlore.dev>
In-Reply-To: <109571.rc559097376@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev> <109571.rc559097376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#discussion_r559229228
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -2,24 +2,24 @@
> [...]
>  
>    nativeBuildInputs = [ python cmake clang ];
>    buildInputs = [ llvmPackages.libclang ] ++
>     lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
>    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
>  
> -  doCheck = true;
> +  doCheck = false;

Here is a more verbose output (captured from my  Mac, testing today's `dev` version of `wasmtime`):
```
---- traps::parse_dwarf_info stdout ----
thread 'traps::parse_dwarf_info' panicked at 'rustc failed: exit code: 1
error[E0463]: can't find crate for `std`
  |
  = note: the `wasm32-wasi` target may not be installed

error: aborting due to previous error

For more information about this error, try `rustc --explain E0463`.
', tests/all/traps.rs:511:5
```
