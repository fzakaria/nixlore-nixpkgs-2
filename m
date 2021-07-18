From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Sun, 18 Jul 2021 15:20:42 +0000
Message-ID: <129408.c882073278@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408#issuecomment-882073278
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 Prompted by your comment I looked at the current man page for `configuration.nix`, and it says that a `swapDevices.*.encrypted.enable` should add encrypted swap devices to `boot.initrd.luks.devices` automatically, but I cannot find the code for it. So I guess it doesn't? This is not strictly related to what you said, though, it was a concomitant discovery.

Anyway, from the contents of  `swap.nix` it seems that swap devices are not mounted in early userspace (as there is no reason for them to be), and they are all registered through the same unit file-based interface, so I think that there is no distinction between primary and secondary swap partitions, and they are all mounted after early userspace, right? Or maybe I am totally missing something.
