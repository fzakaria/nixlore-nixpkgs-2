From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 08:42:03 +0000
Message-ID: <186963.c1221499978@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221499978
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood!
Then I'm quite sure it must be those lines that are responsible: https://github.com/PaulGrandperrin/nix-systems/blob/06edf607ee47ef04ce3a2d255a9abbcfc63db308/flake.nix#L551-L572

I basically can't use the computer without them, so I'll need to find a way to prevent them from running when inside stage1's chroot.

So I guess there's no bug anywhere and everything is working as intended.

However, I'm quite sure I won't be the last one putting `modprobe`s in `powerManagement.powerUpCommands` because unloading and reloading modules before and after suspend is a quite common workaround with buggy drivers.
