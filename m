From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 15:10:25 +0000
Message-ID: <254551.rc1321703942@nixpkgs.nixlore.dev>
In-Reply-To: <254551.rc1321697618@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev> <254551.rc1321697618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#discussion_r1321703942
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -376,6 +376,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>        ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
>        ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
>        ++ optional  (lib.versionAtLeast version "5.8")  elfutils
> +      ++ optional  (lib.versionAtLeast version "6.6")  buildPackages.kmod

Based on https://github.com/NixOS/nixpkgs/commit/50e2bb12f6385f4244a6c52bd9ba75015ead392e it does appear to have something to do with cross-compilation, but I don't know if it is still required.
