From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Wed, 12 Jan 2022 12:46:52 +0000
Message-ID: <109571.rc783042162@nixpkgs.nixlore.dev>
In-Reply-To: <109571.patch.c405fb52d358@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev> <109571.patch.c405fb52d358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#discussion_r783042162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -2,23 +2,27 @@
> [...]
> +  cargoSha256 = "sha256-IXrE1XVZUnyCbOcC0eEZKtI97YRA9Nap3u4tqcbEKf8";
>  
>    nativeBuildInputs = [ python cmake clang ];
>    buildInputs = [ llvmPackages.libclang ] ++
>     lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
>    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
>  
> +  configurePhase = ''

This should likely be preConfigure. If you want to skip configurePhase use dontConfigure instead.
