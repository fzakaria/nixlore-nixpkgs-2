From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Sun, 17 Jan 2021 19:14:29 +0000
Message-ID: <109571.rc559225210@nixpkgs.nixlore.dev>
In-Reply-To: <109571.rc559097418@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev> <109571.rc559097418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#discussion_r559225210
X-GitHub-Login: ggreif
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

Hmm, any good reason why exposing the `Security` framework on the top level is beneficial? After all it is only needed  on `Darwin` (and once), not unconditionally. When `grep`-ping through the sources, I see all three styles (and  this file was not originally written by me). I have checked in a compromise 1fb2969, which is using `with` and shortens the list, while opening the  frameworks only in the `Darwin` case.
