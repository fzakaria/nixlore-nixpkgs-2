From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault in update-desktop-database
Date: Mon, 18 Sep 2023 19:37:05 +0000
Message-ID: <255953.c1724254345@nixpkgs.nixlore.dev>
In-Reply-To: <255953@nixpkgs.nixlore.dev>
References: <255953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255953#issuecomment-1724254345
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you have a chance to extract the backtrace? Something like might get it for you:

```
$ sudo coredumpctl debug -r update-desktop-database
gdb > bt
```

`util-linux` does not seem to be directly involved in `SIGSEGV`. It's either a miscompilation of `update-desktop-database` or a non-deterministic crash and you might have landed on a wrong commit. Second sounds more plausible given that we did not have many reports yet.

Is `build-vm` enough to trigger the failure? What command did you use to reproduce? It did not fail for me.

```
$ nixos-rebuild build-vm --flake .#testutil
building the system configuration...
warning: Git tree '/home/slyfox/dev/bugs/nixpkgs-util-linux' is dirty

Done.  The virtual machine can be started by running /nix/store/cxfhpm6hjx2vhrn7x2mzaqq09vmc2zhh-nixos-vm/bin/run-nixos-vm
```
