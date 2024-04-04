From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Thu, 04 Apr 2024 12:42:04 +0000
Message-ID: <246835.c2037099768@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2037099768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My system did not boot anymore after a kernel upgrade with this secret part commented.

I highly doubt that the kernel update has anything to do with this.

> So the question remains, did the 23.05 installer placed/define my secret wrongly

yes, I think you got a remove feature which leaks the luks disk secret in the initrd which got removed.

> and is there not other way to fix this than re-installing with a fixed installer.

Regenerate the your hardware-configuration.nix and make sure it includes the section for the luks disk.
I don't have enough time to walk you through every step, please seek help in the wider community but your problem is very likely unrelated to what I am fixing related to build-vms.
