From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Tue, 01 Mar 2022 14:43:45 +0000
Message-ID: <162070.c1055518234@nixpkgs.nixlore.dev>
In-Reply-To: <162070@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055518234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I am missing some secret "qemu, you go fast" switch? My qemu-fu is not strong.

Okay, my qemu-fu is stronger now.

@Mic92 wrote:

> Would there some way for me to test this? I have powerful x86 machines at my disposal?

Here is the `shell.nix` to get you a mips64el testing VM on other architectures:  https://github.com/a-m-joseph/mips64-nixpkgs-qemu

You need #161158 (including the additional commit 97b66ca2548e0586cfea72f1f0da40ac7ef3b36a that I just pushed to it a few minutes ago).  Then check out https://github.com/a-m-joseph/mips64-nixpkgs-qemu , run `nix-shell`, wait for the kernel/initrd/qemu to build, and then you should get a kernel boot and shell inside the mips emulator.  See the README.md from that repo for what it should look like.

The initrd created by `shell.nix` will mount the host machine's `/nix/store` via `9p` (read-only, of course) inside the guest on `/nix/store`, so if you build something on the host `pkgs.pkgsCross.mips64el-linux-gnuabi64.SOME_PACKAGE` you can execute it directly once the guest boots.  The `shell.nix` demonstrates this using the `hello` derivation.

@grahamc, I'll follow up with you.  Right now I need to sleep.
