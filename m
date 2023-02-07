From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 07 Feb 2023 22:42:09 +0000
Message-ID: <202347.rc1099356389@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1099299755@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1099299755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1099356389
X-GitHub-Login: winterqt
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

I'm guessing this may have been done for a reason (weird splicing stuff?), as it was present in the before diff.
