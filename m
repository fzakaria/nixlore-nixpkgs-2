From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sun, 12 Feb 2023 13:45:35 +0000
Message-ID: <202347.rc1103806127@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1099299755@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1099299755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1103806127
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -37,8 +37,7 @@ in rec {
>    build = stdenv.mkDerivation {
>      name = "stdenv-bootstrap-tools";
>  
> -    nativeBuildInputs = [ buildPackages.nukeReferences buildPackages.cpio ]
> -      ++ lib.optionals targetPlatform.isAarch64 [ buildPackages.darwin.sigtool ];
> +    nativeBuildInputs = [ buildPackages.nukeReferences ];

Hmm, it doesn't make sense to me either. I removed it.

It builds fine without it, though we're no longer cross-compiling, so any package set will work now, I think.
