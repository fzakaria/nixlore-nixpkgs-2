From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:27:36 +0000
Message-ID: <202347.rc1060693553@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060693553
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -313,51 +256,58 @@ in rec {
> [...]
>        # This approximates a bootstrap version of libSystem can that be
>        # assembled via fetchurl. Adapted from main libSystem expression.
>        mkdir libSystem-boot
>        cp -vr \
> -        ${darwin.darwin-stubs}/usr/lib/libSystem.B.tbd \
> -        ${darwin.darwin-stubs}/usr/lib/system \
> +        ${stdenv.cc.libc_dev}/lib/libSystem.B.tbd \
> +        ${stdenv.cc.libc_dev}/lib/system \

This seems to work on both archs, but I think that's because the stubs are also already part of the libsystem build on the 10.12 SDK?
