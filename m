From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Sat, 04 Jan 2025 17:28:32 +0000
Message-ID: <246835.c2571362289@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2571362289
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I left it for a while. but looked again now.

>> My system did not boot anymore after a kernel upgrade with this secret part commented.
> 
> I highly doubt that the kernel update has anything to do with this.

Well, as soon as a kernel update arrived and I had the section commented during build/switch.
I would get an error on the next boot;

```
waiting for 10 seconds for key file /crypto_keyfile.bin to appear
An error occurred in stage 1 of the boot process , which must mount the root filesystem on '/mnt-root' and then start stage 2.
```
> Regenerate the your hardware-configuration.nix and make sure it includes the section for the luks disk. I don't have enough time to walk you through every step, please seek help in the wider community but your problem is very likely unrelated to what I am fixing related to build-vms.

Generated a new hardware-configuration.nix but saw no meaningful differences with the original.
But based on your luks disk remark,I noticed this line in my configuration.nix.

```
boot.initrd.luks.devices."luks-xxx-xxx-4a5c-bf91-xxx".keyFile = "/crypto_keyfile.bin";
```

After commenting that one too booting worked again.
