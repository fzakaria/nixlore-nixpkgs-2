From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Sun, 25 Apr 2021 07:07:58 +0000
Message-ID: <106574.c826271394@nixpkgs.nixlore.dev>
In-Reply-To: <106574@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#issuecomment-826271394
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add on... I see a path forward where `make-disk-image.nix` can still do most of the work here so everyone using it downstream (e.g. nixos-generators) can benefit, and the images will still only require one disk rather than two.

The main issues I saw there were (a) `copytofs` used for copying the closure doesn't support ZFS and (b) even if it did the zpool would have to be created inside the VM (since you need to be root with ZFS modules loaded to do that).

But maybe if the VM instantiation in make-disk-image.nix worked a little more like it does here, then the ext4 FS (if the image is being generated with ext4) could be created inside the VM too, and the process for ZFS would be identical.
