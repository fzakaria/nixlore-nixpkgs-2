From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use persistent block device names
Date: Mon, 19 Jun 2023 11:17:56 +0000
Message-ID: <236656.c1597001165@nixpkgs.nixlore.dev>
In-Reply-To: <236656@nixpkgs.nixlore.dev>
References: <236656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1597001165
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it is not that simple:

```
emily@yuyuko ~> /nix/store/66wby349s40sp4pyzj40s01kzrxhpc7f-e2fsprogs-1.47.0-bin/bin/mkfs.ext4 test.img
mke2fs 1.47.0 (5-Feb-2023)
dyld[13680]: missing symbol called
fish: Job 1, '/nix/store/66wby349s40sp4pyzj40…' terminated by signal SIGABRT (Abort)
```

I don't really have any idea where to start debugging it. Homebrew has a package that apparently works, so it should be possible to fix. I'll try to take a look tomorrow.
