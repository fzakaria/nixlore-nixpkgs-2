From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Mon, 20 Jun 2022 15:07:00 +0000
Message-ID: <177963.c1160562420@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1160562420
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean I haven't written it in the issue but if possible it would be nice to be able to customize the partitions in `build-vm` as well.

Something else I've been thinking about (but I'm not entirely sure if I'm correct with this): `virtualisation.fileSystems` is not used for anything other than configuring filesystems for VMs in tests and `build-vm`, right? Could we perhaps check if the user has explicitly set `virtualisation.fileSystems."/"` (or `/boot`, `/nix`, etc.) and then use that value instead? That should not break the tests you mentioned before since they only add their own mounts as far as I can tell. And it also shouldn't cause problems with production configurations since those use `fileSystems` instead.

For the initrd we'd need a different solution. Perhaps a new option in `virtualisation` to set `postDeviceCommands` (and other initrd options) explicitly for VMs (although that feels kinda dirty) or a flag in `virtualisation` to disable filesystem initialization in the initrd?
