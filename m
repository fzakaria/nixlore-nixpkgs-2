From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: libiscsi support
Date: Sun, 17 Jan 2021 12:14:18 +0000
Message-ID: <95274.c761802412@nixpkgs.nixlore.dev>
In-Reply-To: <95274@nixpkgs.nixlore.dev>
References: <95274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95274#issuecomment-761802412
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
> If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.
> 
> Result of `nixpkgs-review pr 95274` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
>  11 packages marked as broken and skipped:
> 4 packages failed to build and are new build failures:
> * cot: log https://termbin.com/dort
> * (python38Packages.cot): log was empty
> * python37Packages.cot: log https://termbin.com/59tw
> * python39Packages.cot: log https://termbin.com/2jf1
> 
>  6 packages built:

It builds just fine on my machine.
```
$ uname -sr
Darwin 19.6.0
$ nixpkgs-review pr 95274
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/95274/head:refs/nixpkgs-review/1
$ git worktree add /Users/misuzu/.cache/nixpkgs-review/pr-95274-3/nixpkgs 5d9a3e2e5a05b979d3953eeeb1a8282b241a1f53
Preparing worktree (detached HEAD 5d9a3e2e5a0)
Updating files: 100% (24008/24008), done.
HEAD is now at 5d9a3e2e5a0 cargo-c: 0.7.0 -> 0.7.1
$ git merge --no-commit c5dd597870e90f2bf9a03c5a61517eab5c145740
Auto-merging pkgs/top-level/all-packages.nix
Auto-merging pkgs/applications/virtualization/qemu/default.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/misuzu/.cache/nixpkgs-review/pr-95274-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/95274

11 packages marked as broken and skipped:
alpine-make-vm-image cloud-init cloud-utils multibootusb python37Packages.guestfs python38Packages.guestfs python39Packages.guestfs qemu_xen qemu_xen-light qemu_xen_4_10 qemu_xen_4_10-light

9 packages built:
cot libiscsi out-of-tree python37Packages.cot python39Packages.cot qemu qemu-utils qemu_kvm qemu_test
```
