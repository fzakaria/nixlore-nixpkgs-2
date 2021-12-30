From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: build with jemalloc
Date: Thu, 30 Dec 2021 15:39:22 +0000
Message-ID: <152731.rc776776248@nixpkgs.nixlore.dev>
In-Reply-To: <152731.patch.2a699029f43a@nixpkgs.nixlore.dev>
References: <152731@nixpkgs.nixlore.dev> <152731.patch.2a699029f43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152731#discussion_r776776248
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -100,6 +100,9 @@ in stdenv.mkDerivation rec {
>      "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
>    ] ++ optionals stdenv.targetPlatform.isMusl [
>      "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
> +  ] ++ optionals stdenv.isDarwin [

Jemalloc does not build on aarch64-darwin https://github.com/NixOS/nixpkgs/issues/152056

Let's use jemalloc on x86_64-darwin only

```suggestion
  ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64) [
```
