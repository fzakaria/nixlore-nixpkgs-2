From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH host key changing on every boot
Date: Sat, 08 Oct 2022 13:26:16 +0000
Message-ID: <195073.c1272319641@nixpkgs.nixlore.dev>
In-Reply-To: <195073@nixpkgs.nixlore.dev>
References: <195073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195073#issuecomment-1272319641
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your root filesystem a tmpfs?

This.

https://github.com/Baitinq/nixos-server/blob/587e04cb3a48d3e99f5ee15e225b1b5e831d99a1/hardware/pi/disks.nix#L53-L57

You don't have a persistent storage for the generated ssh keypair below /etc/ssh, so they vanish when you reboot.
