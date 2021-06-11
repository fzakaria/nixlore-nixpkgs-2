From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootQemuRiscv64Smode: init
Date: Fri, 11 Jun 2021 20:16:36 +0000
Message-ID: <125448.rc650242447@nixpkgs.nixlore.dev>
In-Reply-To: <125448.rc650183091@nixpkgs.nixlore.dev>
References: <125448@nixpkgs.nixlore.dev> <125448.rc650183091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125448#discussion_r650242447
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -323,6 +323,18 @@ in {
> [...]
> +  ubootQemuRiscv64Smode = buildUBoot {
> +    defconfig = "qemu-riscv64_smode_defconfig";
> +    extraMeta.platforms = ["riscv64-linux"];
> +    extraPatches = [
> +      (fetchpatch {
> +        url = "https://salsa.debian.org/debian/u-boot/-/raw/sid/debian/patches/riscv64/qemu-riscv64_smode-sifive-fu540-fix-extlinux-define-.patch";
> +        sha256 = "0vf9v8zd6k1hlglfk29mzcsz9dxsfp112llhwx627wzbsy6hrcgm";
> +      })

Ok, updated the commit to pin to the correct commit.
