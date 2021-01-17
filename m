From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Sun, 17 Jan 2021 23:46:54 +0000
Message-ID: <109571.rc559257927@nixpkgs.nixlore.dev>
In-Reply-To: <109571.rc559097418@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev> <109571.rc559097418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#discussion_r559257927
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

> When grep-ping through the sources

That usually include a lot of old packages which should be changed, too.

> Hmm, any good reason why exposing the Security framework on the top level is beneficial?

I don't know the reason right now but darwin like pkgs shouldn't be in inputs. Using with does not solve that.
