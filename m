From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: handle new checksum types in initrd
Date: Mon, 14 Jun 2021 18:35:42 +0000
Message-ID: <126158.c860903855@nixpkgs.nixlore.dev>
In-Reply-To: <126158@nixpkgs.nixlore.dev>
References: <126158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126158#issuecomment-860903855
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd need a btrfs that uses the new checksums (i.e. `mkfs.btrfs --checksum=xxhash`).

Creating one on a USB drive and making your configuration try to mount it in initrd (`neededForBoot`?) should be enough to repro the issue and verify the fix.
