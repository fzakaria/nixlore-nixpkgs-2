From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 26 Nov 2024 13:53:10 +0000
Message-ID: <260754.c2500863117@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2500863117
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Daholli Thanks for sharing, and speedy recovery!

Perhaps of interest to people considering going down the UEFI/NixOS/downstream kernel route:

Raspberry's kernel has the whole ACPI subsystem disabled (or rather not enabled) in comparison to a generic NixOS aarch64 kernel, and therefore all the modules that depend on it, like e.g. tpm-*, which is a dependency of systemd in initrd.

I noticed that their kernel disables support for the memory cgroup controller by default.

Furthermore, i failed at booting a VM with cloud-hypervisor, because the RPi5's SoC generic interrupt controller does not support (or perhaps is not licensed to?) message signaled interrupts, a requirement for virtio-pci.

I also have the RPi5 Active Cooler attached, which goes nuts if not properly initialized, and most of the accesories (like ethernet) are hanging now off the new RP1 chip, but otherwise i might perhaps wait until more support for the RPi5 has been upstreamed, considering i'm not interested/comfortable in maintaining a fork until then.
