From: "cakmakb" <cakmakb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia drivers fail to install
Date: Mon, 19 Dec 2022 10:53:59 +0000
Message-ID: <205125.c1357455748@nixpkgs.nixlore.dev>
In-Reply-To: <205125@nixpkgs.nixlore.dev>
References: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125#issuecomment-1357455748
X-GitHub-Login: cakmakb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for keeping this issue in mind!

First: Is there anything I can do to provide more Information?

I'm just trying to understand: I've read `/proc/cmdline` contains the kernel parameters provided to the kernel on boot. So this should be the same string I added my `acpi=off` by pressing e in the boot menu, right? How can this cause issues later on if the system is up and running / while building something? Except for the hashes it contains the same on my other machine that works: 

`initrd=\efi\nixos\96j5hm4hg0q35cah13dvjqgkhwm01i2h-initrd-linux-5.15.83-initrd.efi init=/nix/store/cjpfww41qf9b6z27fyskfc637dp2vxf7-nixos-system-hpZbook17-22.11.1008.0938d73bb14/init loglevel=4
`

I had to `nixos-rebuild switch` today since I installed new software. I had a couple of minutes so I also added a `--upgrade` and it failed when building the nvidia drivers. I could resolve it again by temporarily adding `acpi=off` as a kernel parameter. I am now running kernel 5.15-83 and nvidia 520.56.06 successfully after a reboot. Btw. I had no issues with vmware-workstation. I can remember I had to build kernel modules on other distros for vmware in the past.

A couple of days ago I had some spare time and I had a look into the build log I posted. Some errors remind me of issues I had a long time ago when I tried to compile something with a wrong compiler (or wrong version of a compiler). The first error for example is:  `/nix/store/95dsmwshpvw8lc5gbjxfl7qivdcsg9rp-linux-5.15.81-dev/lib/modules/5.15.81/source/include/asm-generic/percpu.h:2: error: unterminated #ifndef`. I looked into the source file, yes there is no #ifndef. But if this is error worthy nobody should be able to build it. Could this be related to the multiple entries `cc1: some warnings being treated as errors`? Maybe some missing parameters for compilation? I mean even if it builds successfully there must be 100s or 1000s of warnings I can see flying by. If these are treated as errors of course the build is going to fail.

Anyway thanks again for your reply. If it's holiday season for you take some time off, this is not a deal breaker for me ;-)
