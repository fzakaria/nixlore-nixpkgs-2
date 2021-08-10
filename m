From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Tue, 10 Aug 2021 21:38:47 +0000
Message-ID: <127922.rc686340034@nixpkgs.nixlore.dev>
In-Reply-To: <127922.rc657871678@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev> <127922.rc657871678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#discussion_r686340034
X-GitHub-Login: lovesegfault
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

Yeah, I really don't think `zlib.dev` is the right thing there.

You probably want to add `zlib` to `buildInputs` instead of `zlib.dev` to `nativeBuildInputs`.
