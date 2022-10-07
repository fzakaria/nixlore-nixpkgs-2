From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix build for no_std targets
Date: Fri, 07 Oct 2022 08:39:52 +0000
Message-ID: <190697.rc989842236@nixpkgs.nixlore.dev>
In-Reply-To: <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
References: <190697@nixpkgs.nixlore.dev> <190697.patch.bac7ee320820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190697#discussion_r989842236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -107,6 +107,8 @@ in stdenv.mkDerivation rec {
>      "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
>    ] ++ optionals stdenv.targetPlatform.isMusl [
>      "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
> +  ] ++ optionals (rust.toRustTargetNoStd stdenv.targetPlatform) [

```suggestion
  ] ++ optionals (rust.IsNoStdTarget stdenv.targetPlatform) [
```
