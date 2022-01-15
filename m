From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 15 Jan 2022 10:36:48 +0000
Message-ID: <154308.c1013659194@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1013659194
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why test does not fail for me. I'm on NixOS unstable.

Looking at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/binfmt.nix#L23-L32 I probably don't use `if wrapInterpreterInShell then` branch. That seems to depend on interpreter name: `preserveArgvZero = "qemu-${qemuArch}" == baseNameOf interpreter;`.

Probably was already fixed by 29acc14f0db8957855c1e629a105992a4c975100 `Merge pull request #143060 from zhaofengli/binfmt-argv0`.
