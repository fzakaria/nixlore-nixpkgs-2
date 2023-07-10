From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Mon, 10 Jul 2023 19:52:50 +0000
Message-ID: <228355.c1629633414@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1629633414
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if the base is rebuilt each time but builds to exactly the same thing (e.g. because it's flake-locked and the lock doesn't change), that would be OK, or have I missed something?

If everything is locked, this should work fine.

> In some ways it would be more convenient to me if we could avoid rebuilding the base erofs image every time on boot, for example by having a way of pointing the run-vm.sh script to a path (`VM_BASE_IMAGE=$PWD/base.erofs`?), and avoid rebuilding it if it already exists.

Mhm, I don't love it because that means you have to manually clean up state and it will never be clear when/that you have to do it. This already happens to me with the normal disk image of the VM.
