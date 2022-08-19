From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Fri, 19 Aug 2022 17:37:30 +0000
Message-ID: <186963.c1220927955@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220927955
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin This is not a problem:

> ```
> # Allow the kernel to find our firmware.
> if [ -e /sys/module/firmware_class/parameters/path ]; then
>   echo -n "/nix/store/br75p4vmxwf78nsll6513wfhvlasy4sc-firmware/lib/firmware" > /sys/module/firmware_class/parameters/path
> fi

Because by this point any kernel modules that are necessary for stage 1 and their firmware are already loaded. The solutions you propose are predicated on the assumption that this kernel module should be loaded during stage 1. It should not. It's not in your `boot.initrd.kernelModules`, and it's not even present in your initrd. Whatever is causing the module to be loaded in stage 1 is the problem.
