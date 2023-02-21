From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Tue, 21 Feb 2023 12:29:45 +0000
Message-ID: <216826.c1438399912@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1438399912
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand the issue and what needs to be done tbh

so `nixos-rebuild switch` will run `systemctl daemon-reload` and `daemon-reexec`. That will replace some of the `.mount` units to use new-style `What=` (the source for the mount) that uses by-diskseq paths. But if udev is **not** re-triggered at the same time, those paths will not be created.

Now, worst case, this can potentially make /boot (or /efi) inaccessible, so updating the boot-loader will fail.

The recommendation by systemd developers is to always do `udevadm control --reload; udevadm trigger` when updating systemd/udev.
