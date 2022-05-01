From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 17:41:38 +0000
Message-ID: <161788.c1114294593@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114294593
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also had SWAP enabled (with hibernation) on an install with LUKS. The partition was created, but the config. uses `device = "/dev/disk/by-uuid/";` which fails to mount. I displayed the UUID with `blkid` and added it to the config, now it gets mounted. So there is an issue with SWAP partitions on LUKS.

Found the issue on that. It seems the `luksUuid` key set by the partition module is not being filled correctly. Most likely an upstream issue. ~~I made a workaround for now using `blkid`,~~ (used `part["uuid"]` instead) ~~but I'll look to fixing the upstream issue as well down the line~~
