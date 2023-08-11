From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Fri, 11 Aug 2023 03:07:21 +0000
Message-ID: <248293.c1674160547@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1674160547
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems odd. It's a mount unit that's failing? It'd be useful to see `systemctl status var-lib-lxcfs.mount`. Also please share any part of your config having to do with `lxcfs`, including anything in `hardware-configuration.nix`.

I have a hypothesis. It looks like `virtualisation.lxc.lxcfs` creates a systemd service that starts off by mounting a file system. I wonder if you did a `nixos-generate-config` to regenerate `hardware-configuration.nix` while this file system was mounted, creating a `fileSystems."/var/lib/lxcfs"` entry, which would likely create failures during boot.
