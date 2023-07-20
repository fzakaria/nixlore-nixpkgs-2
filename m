From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/stage-1: chase symlinks when copying binaries
Date: Thu, 20 Jul 2023 02:59:41 +0000
Message-ID: <244177.c1643032271@nixpkgs.nixlore.dev>
In-Reply-To: <244177@nixpkgs.nixlore.dev>
References: <244177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244177#issuecomment-1643032271
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was *not* the right solution. Every program that's a symlink to another binary (like all of `busybox` and tons of other programs) is now being duplicated for every symlink that's copied. The problem with `nixosTests.simple` is that the simple test doesn't have enough memory to unpack the now *enormous* initrd. How enormous?

- Without this PR: 12M
- With this PR: 14M

Huh.... That's not so enormous.... But if you *uncompress* the initrd, it becomes clear:

- Without this PR: 28M
- With this PR: ***483M***

And sure enough, if you check the size of the `extra-utils` derivation instead of decompressing the initrd, you get similar sizes. So it absolutely explodes in size and the compressor hides that in the archive. But on systems with low memory, like nixos tests, it runs out of memory just unpacking the thing.

We *cannot* have copies of every binary for every symlink we want to it in `extra-utils`. What we should have done for #243820 was just change the ZFS nixos module to use `util-linux.mount` instead of `util-linux`.
