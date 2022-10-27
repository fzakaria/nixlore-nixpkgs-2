From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Thu, 27 Oct 2022 18:59:21 +0000
Message-ID: <190796.rc1007255157@nixpkgs.nixlore.dev>
In-Reply-To: <190796.rc968152695@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev> <190796.rc968152695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#discussion_r1007255157
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -136,6 +136,9 @@ in stdenv.mkDerivation rec {
>  
>      # Useful debugging parameter
>      # export VERBOSE=1
> +
> +    substituteInPlace compiler/rustc_target/src/spec/linux_musl_base.rs \

> > Or the opposite, if we are building a cross-compiler from musl to glibc, targetPlatform.isMusl will be false, but it _should_ still apply the change because the build.rs will be run with musl.
> 
> Not sure about this one. I'll have to test it.

I tested this by building `pkgsMusl.pkgsCross.aarch64-multiplatform.{fd,cargo}`, and both built fine even without this change.  I don't entirely understand why, but it seems like just enabling it when `targetPlatform` is non-static Musl works fine.
