From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 07 Feb 2023 21:55:37 +0000
Message-ID: <202347.rc1099302791@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1060690825@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1060690825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1099302791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -150,46 +152,45 @@ in rec {
> [...]
> -      cp ${bzip2_.bin}/bin/bzip2 $out/on-server
> -
> -      chmod u+w $out/on-server/*
> -      ${stdenv.cc.targetPrefix}strip $out/on-server/*
> -      nuke-refs $out/on-server/*
> -
> -      (cd $out/pack && (find | cpio -o -H newc)) | bzip2 > $out/on-server/bootstrap-tools.cpio.bz2
> +      ${dumpnar}/bin/dumpnar $out/pack | ${xz}/bin/xz > $out/on-server/bootstrap-tools.nar.xz

Please rely on nativeBuildInputs if possible
