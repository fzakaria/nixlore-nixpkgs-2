From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:45:37 +0000
Message-ID: <217428.rc1145327967@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1145309162@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1145309162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145327967
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figlet/default.nix b/pkgs/tools/misc/figlet/default.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # TODO ATN: How to deal with `emcc' generating split binaries? Should `cp` and `install` be wrapped to also copy associated `.wasm` files? Should patches like this be added all over? Should `emcc` be wrapped to somehow combine the split binaries?

They are mentioning this feature: https://emscripten.org/docs/optimizing/Module-Splitting.html
emcc can generate multiple outputs : JS & WASM, it is not obvious that classical tooling would deal with the multiple outputs.
