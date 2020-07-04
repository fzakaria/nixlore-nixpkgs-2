From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 00:31:33 +0000
Message-ID: <92122.c653700880@nixpkgs.nixlore.dev>
In-Reply-To: <92122@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#issuecomment-653700880
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding a note here that I also need a writable `boot` partition for [testing systemd-boot's boot counters](https://github.com/NixOS/nixpkgs/pull/84204). These counters are state which is contained in the filenames of the boot entries under `/boot/loader/entries`.

If this change is accepted, we should remove this statement from the `nixos-rebuild` manpage, however:
https://github.com/NixOS/nixpkgs/blob/485a99369cc72dab243823335d570756fcacddff/nixos/doc/manual/man-nixos-rebuild.xml#L308
