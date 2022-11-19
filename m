From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck with grub as the bootloader, contrary to configuration.nix
Date: Sat, 19 Nov 2022 12:38:25 +0000
Message-ID: <114827.c1320877217@nixpkgs.nixlore.dev>
In-Reply-To: <114827@nixpkgs.nixlore.dev>
References: <114827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114827#issuecomment-1320877217
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what's happening is that when you switch bootloaders, the old one always remains installed. It's not part of the new closure, so NixOS does not know to explicitly uninstall it.

You need to switch your firmware to the new bootloader too or manually uninstall the old bootloader.

Uninstalling all bootloaders on every boot would be the solution but that probably is not the best idea. We'd have to mark NixOS-installed bootloaders somehow and only uninstall those (unless activated in the current generation) to not disturb other distros installed besides NixOS.   

Even that has problems though if you dual-boot NixOS as we wouldn't want to uninstall the other NixOS installation's bootloaders.  
To do that we'd have to mark all of our bootloaders with an installation-specific ID somehow. I'm not sure that's possible.
