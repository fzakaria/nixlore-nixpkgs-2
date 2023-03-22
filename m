From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:29:11 +0000
Message-ID: <217428.rc1145309162@nixpkgs.nixlore.dev>
In-Reply-To: <217428.r1353340651@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.r1353340651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145309162
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figlet/default.nix b/pkgs/tools/misc/figlet/default.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # TODO ATN: How to deal with `emcc' generating split binaries? Should `cp` and `install` be wrapped to also copy associated `.wasm` files? Should patches like this be added all over? Should `emcc` be wrapped to somehow combine the split binaries?

Can you explain more about these split binaries?  When do you we need each part?  Wrapping `cp` and `install` doesn't sound feasible — there are many more ways to move files around.
