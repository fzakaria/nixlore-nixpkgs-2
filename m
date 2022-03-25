From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Fri, 25 Mar 2022 14:58:26 +0000
Message-ID: <165733.rc835351883@nixpkgs.nixlore.dev>
In-Reply-To: <165733.patch.590045f1d15d@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev> <165733.patch.590045f1d15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#discussion_r835351883
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -17,8 +17,8 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
>    armv6l-musl  = muslpi;
>    aarch64-musl = aarch64-multiplatform-musl;
>    riscv64 = riscv64;
> -  mips64el-linux-gnuabin32 = lib.systems.platforms.mips64el-linux-gnuabin32;
> -  mips64el-linux-gnuabi64  = lib.systems.platforms.mips64el-linux-gnuabi64;
> +  mips64el-linux-gnuabin32 = lib.systems.examples.mips64el-linux-gnuabin32;
> +  mips64el-linux-gnuabi64  = lib.systems.examples.mips64el-linux-gnuabi64;

The `examples` set is in scope due to the `with` above, so we should use that for consistency.

```suggestion
  mips64el-linux-gnuabin32 = mips64el-linux-gnuabin32;
  mips64el-linux-gnuabi64  = mips64el-linux-gnuabi64;
```
