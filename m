From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udevil: refactor and fix #35650
Date: Mon, 26 Jul 2021 04:52:34 +0000
Message-ID: <128841.c886372929@nixpkgs.nixlore.dev>
In-Reply-To: <128841@nixpkgs.nixlore.dev>
References: <128841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128841#issuecomment-886372929
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin , why are we adding the devmon service? All this does is to (try to) spawn an invalid instance named `devmon@multi-user`?

oh there's a devmon module already i didn't check
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/devmon.nix
Does it work?

why is there even a udevil module 
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/udevil.nix
all it does is give it the SUID bit which according to the arch wiki isn't needed
https://wiki.archlinux.org/title/Udisks#Mount_helpers
```
Note: devmon only uses udisks or udisks2 for mounting (in this order) if udevil or pmount miss the SUID permission. To remove this permission, run chmod -s /usr/bin/udevil as root.
```
