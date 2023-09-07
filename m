From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Thu, 07 Sep 2023 01:20:19 +0000
Message-ID: <202347.rc1317977516@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1317969665@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1317969665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1317977516
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -204,98 +203,42 @@ in rec {
> [...]
> -      echo Unpacking the bootstrap tools...
> -      $mkdir $out
> -      $bzip2 -d < $tarball | (cd $out && $cpio -i)
> -
> -      # Set the ELF interpreter / RPATH in the bootstrap binaries.
> -      echo Patching the tools...
> +  bootstrapTools = derivation {
> +    inherit system;

The error can also be replicated in darwin repl with  `freshBootstrapTools.bootstrapTools`
