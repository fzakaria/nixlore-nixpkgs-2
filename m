From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-23.05] linuxManualConfig: always depend on ubootTools
Date: Tue, 23 May 2023 11:43:55 +0000
Message-ID: <233475.rc1202151543@nixpkgs.nixlore.dev>
In-Reply-To: <233475.patch.2b3e0919112e@nixpkgs.nixlore.dev>
References: <233475@nixpkgs.nixlore.dev> <233475.patch.2b3e0919112e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233475#discussion_r1202151543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -100,13 +100,13 @@ stdenv.mkDerivation ({
> [...]
> -      ++ optional  (lib.versionOlder version "5.8") libelf
> -      ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
> -      ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
> -      ++ optional  (lib.versionAtLeast version "5.8")  elfutils
> -      ;
> +  nativeBuildInputs = [
> +    bc gmp libmpc mpfr nettools openssl perl python3Minimal rsync ubootTools
> +    zstd

if we are reformatting this anyway then we might switch to one package per line.
