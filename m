From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 13:14:07 +0000
Message-ID: <109001.c757943330@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-757943330
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, those are the ZFS packages, not modules. They're independent of the kernel.

We should still have a look into that as there might be incompatibilities in libvirt and Docker when they're compiled against a different ZFS version from the kernel module that's running in the system but that's a separate issue.

The actual problem seems to be that zfsStable is *somehow* evaluated in `boot.extraModulePackages` but not actually part of that list in the end (zfsUnstable is).
