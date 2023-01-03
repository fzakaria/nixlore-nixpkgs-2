From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:24:53 +0000
Message-ID: <202347.rc1060690825@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060690825
X-GitHub-Login: stephank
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

Probably the biggest change in this PR is the complete change of pack outputs.

The builtin `<nix/fetchurl.nix>` has support for xz compression and unpacking NARs since Nix 1.11, and since NixOS 22.11 we require Nix 2.3 at least. So changing the archive format and passing `unpack = true` means we no longer need any separate (uncompressed) tools to unpack the archive.

The current tarball appears to be 75 MiB on ARM / 85 MiB on Intel, while the new ones are 50 MiB / 62 MiB, so that's also some nice savings switching from bzip2 to xz.
