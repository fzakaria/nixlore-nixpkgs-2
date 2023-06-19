From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use persistent block device names
Date: Mon, 19 Jun 2023 11:08:44 +0000
Message-ID: <236656.c1596987474@nixpkgs.nixlore.dev>
In-Reply-To: <236656@nixpkgs.nixlore.dev>
References: <236656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1596987474
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wasn't expecting `e2fsprogs` to be portable enough to build on Darwin but apparently it is, except that all the tests fail horribly. Not sure if it's just a matter of skipping the tests on Darwin or if something is more fundamentally broken there.

The actual observed issue is that the VM run script references a Linux `mkfs.ext4` (but Darwin versions of all other tools), I guess because `pkgs` here is for the guest system?
