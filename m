From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 01:09:43 +0000
Message-ID: <203641.c1336590126@nixpkgs.nixlore.dev>
In-Reply-To: <203641@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#issuecomment-1336590126
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One overall note, still reading this whopper of a PR: I think the lack of separation of concerns by shoving *filesystem creation duties* with *disk image creation duties* in the same expression/derivation is likely to cause issues overall. And we're seeing even less separation of concern by addition of irrelevant *machine state* (EFI vars) within this, I don't really like this.
