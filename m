From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Tue, 15 Jun 2021 00:31:11 +0000
Message-ID: <125451.rc651363655@nixpkgs.nixlore.dev>
In-Reply-To: <125451.rc649926359@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.rc649926359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r651363655
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -96,6 +97,12 @@ addEntry() {
>      fi
>      echo "  LINUX ../nixos/$(basename $kernel)"
>      echo "  INITRD ../nixos/$(basename $initrd)"
> +    echo "  APPEND init=$path/init $extraParams"

Anyways I pushed my changes so maybe you can take a look. The `ubootExtlinux` test will simply be stuck in a bootloop, so you may need to run qemu manually to test it.
