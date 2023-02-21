From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Tue, 21 Feb 2023 14:35:14 +0000
Message-ID: <216826.c1438595911@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1438595911
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might not have this issue given we set up explicit `/etc/fstab` entries foor `/boot` with the default `hardware-configuration.nix` that uses `/etc/disks/by-uuid/<blah>`  to set up the `/boot` mount point instead of letting `systemd` synthesise the `.mount` file

This only affects people who remove the `/boot` entry from `fileSystems` and use the systemd-builtin `boot.automount`.    I happen to be relying on this behaviour on my hosts but it's definitely not the default in NixOS.

However retriggering udev rules is probably still a good idea; albeit maybe not a blocker?
