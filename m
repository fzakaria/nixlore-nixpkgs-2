From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Sun, 17 Jan 2021 08:34:13 +0000
Message-ID: <109571.rc559097418@nixpkgs.nixlore.dev>
In-Reply-To: <109571.patch.c405fb52d358@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev> <109571.patch.c405fb52d358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#discussion_r559097418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -2,24 +2,24 @@
> [...]
>    };
>  
> -  cargoSha256 = "1r1fm28zaxfbzd17jzaz8ql6ss6y6djgdhpfpkvpbw9l8l06x4lc";
> +  cargoSha256 = "0qjaanf62zvk1xk7npg36j53plq5cnls8z549680fhy8rszybzbj";
>  
>    nativeBuildInputs = [ python cmake clang ];
>    buildInputs = [ llvmPackages.libclang ] ++
>     lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
  buildInputs = [ llvmPackages.libclang ]
    ++ lib.optionals stdenv.isDarwin [ Security ];
```
Please inherit this in top-level and add it as an input.
