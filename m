From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (complicated) GUI applications running through Rosetta segfault
Date: Sat, 15 Jul 2023 18:39:09 +0000
Message-ID: <209242.c1636852926@nixpkgs.nixlore.dev>
In-Reply-To: <209242@nixpkgs.nixlore.dev>
References: <209242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209242#issuecomment-1636852926
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a try and made https://github.com/zhaofengli/rosetta-spice to patch Rosetta to fix the problem, and there is a NixOS module that will configure everything. It [hooks sys_mmap](https://github.com/zhaofengli/rosetta-spice/blob/main/src/hooks/mmap.c) to map enough of the binary until PT_INTERP. Hopefully this will all become obsolete soon - I want things to work _now_ so I got my hands dirty 😛

As a bonus, it also allows you to use AOT without [needing the host to configure it](https://developer.apple.com/documentation/virtualization/running_intel_binaries_in_linux_vms_with_rosetta#4239539). This requires either macOS Sonoma or setting `virtualisation.rosetta-spice.rosettaPkg` to `packages.aarch64-linux.rosetta` from the flake. However, AOT appears to be buggy at the moment and complex programs either segfault when running or OOM during translation.

WIth AOT enabled:

- `p7zip`: Runs
- `geekbench_5`: Runs
- `spotify`: `AOT header specified too many segments`
- `saleae-logic`: Segfaults
- `geekbench_6`: Segfaults
- `chromium`: `rosettad` OOMs during translation
