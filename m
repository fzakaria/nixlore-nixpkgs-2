From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 10:58:44 +0000
Message-ID: <176694.rc891075211@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891075211
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -144,7 +161,7 @@ in stdenv.mkDerivation rec {
>      ++ optionals stdenv.isDarwin [ libiconv Security ]
>      ++ optional (!withBundledLLVM) llvmShared;
>  
> -  outputs = [ "out" "man" "doc" ];
> +  outputs = [ "out" ] ++ optionals (!fast_cross) [ "man" "doc" ];

As with cargo, we should make sure documentation etc is still accessible in the cross-compiler versions.
