From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Thu, 24 Jun 2021 18:32:57 +0000
Message-ID: <127922.rc658190230@nixpkgs.nixlore.dev>
In-Reply-To: <127922.rc657871678@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev> <127922.rc657871678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#discussion_r658190230
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -312,7 +314,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>        ++ optional  (lib.versionAtLeast version "4.14" && lib.versionOlder version "5.8") libelf
>        # Removed util-linuxMinimal since it should not be a dependency.
>        ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
> -      ++ optional  (lib.versionAtLeast version "5.2")  cpio
> +      ++ optional  (lib.versionAtLeast version "5.2")  [ cpio python3 zlib.dev pahole ]

nativeBuildInputs is for dependencies that are supposed to be run during the build; i.e. cmake.

buildInputs is for regular dependencies whose files content is referenced by or during the build; i.e. libraries.

Whether it works or not isn't really the important bit here, it's about declaring things properly so that everything works nicely as it should.  
Cross-compilation is a good example as nativeBuildInputs need to run on the builder which has a different CPU ISA than the target. This is mostly done automatically but the system needs to be told what's what to be able to do such things.
