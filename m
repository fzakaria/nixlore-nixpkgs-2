From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 22:49:48 +0000
Message-ID: <231951.rc1228777305@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228777305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

I will answer the question on AArch64, here's my method:
- Compile a lanzaboote stub for AArch64 via cross-compilation, put it in an ESP directory in the EFI fallback directory or whatever (you can run it via EFI shell).
- Run `export OVMF="$(nix-build -A pkgsCross.aarch64-multiplatform.OVMF.fd)/" ; qemu-system-aarch64 -cpu max -drive if=pflash,format=raw,file="/tmp/QEMU_EFI.raw" -drive format=raw,file=fat:rw:/tmp/esp -net none -nographic -serial mon:stdio -machine virt -m 2G` where `/tmp/esp` is your ESP directory.
- Boot the lanzaboote stub.

It will fail with "did you run lzbt?" which is expected, proving its ability to run code properly on AArch64 if I'm not wrong.

Therefore, it does work @alyssais without any issue on this target, at least, in a VM. For an actual machine, I still need a new systemd release, otherwise I'd need to go through some serious hoops which I don't think are blocker for the "reimport nixpkgs" discussion (are they?).
