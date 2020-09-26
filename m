From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 26 Sep 2020 09:08:03 +0000
Message-ID: <98299.c699465885@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-699465885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd-homed needs this tools in scope, should we always include them, or make a nixos module to enable them?
> `mkfs.xfs` mkfs.btrfs`and`mkfs.ext4`

What does "in scope" mean here? `$PATH`? Does it go via `systemd-makefs.service`, or is a different logic?

There's similar problems for `x-systemd.makefs`, `x-systemd.growfs`, and I doubt hardcoding paths to the specific tools will do us a favour. If these calls are dispatched via `systemd-makefs.service`, and `systemd-makefs.service` can be persuaded to look in `$PATH`, we should have a way to add this to its PATH while assembling NixOS, without needing it for building.

Edit: Hmm, apparently it seems to have its own logic in `src/home/homework-luks.c`. However, we could add these tools to `systemd-homed.service`'s `$PATH`, could we?
