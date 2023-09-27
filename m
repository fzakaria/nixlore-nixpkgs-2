From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-tmff2: init at v0.81
Date: Wed, 27 Sep 2023 06:09:57 +0000
Message-ID: <257386.c1736761790@nixpkgs.nixlore.dev>
In-Reply-To: <257386@nixpkgs.nixlore.dev>
References: <257386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257386#issuecomment-1736761790
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to force-push to fix indentation error. My ``nixpkgs-review pr 257386`` output:
```console
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 257386
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/257386/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 * [new ref]                   refs/pull/257386/head -> refs/nixpkgs-review/1
$ git worktree add /home/smj/.cache/nixpkgs-review/pr-257386/nixpkgs f75e92b46b97df7cc05a1db95ac2607a7207ad1c
Preparing worktree (detached HEAD f75e92b46b97)
Updating files: 100% (37286/37286), done.
HEAD is now at f75e92b46b97 Merge pull request #257506 from Artturin/pinyinfixstrict
$ git merge --no-commit --no-ff 73683e0e6cca42af6437b80c50a93dcea7b01b71
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-257386/nixpkgs nixpkgs-overlays=/run/user/1000/tmpu27uotpy --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/smj/.cache/nixpkgs-review/pr-257386/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/257386

2 packages marked as broken and skipped:
linuxKernel.packages.hardkernel_4_14.hid-tmff2 linuxPackages_hardkernel_latest.hid-tmff2

23 packages built:
linuxKernel.packages.linux_4_14.hid-tmff2 linuxPackages_4_14_hardened.hid-tmff2 linuxKernel.packages.linux_4_19.hid-tmff2 linuxPackages_4_19_hardened.hid-tmff2 linuxKernel.packages.linux_5_10.hid-tmff2 linuxPackages_5_10_hardened.hid-tmff2 linuxKernel.packages.linux_5_15.hid-tmff2 linuxPackages_5_15_hardened.hid-tmff2 linuxKernel.packages.linux_5_4.hid-tmff2 linuxPackages_5_4_hardened.hid-tmff2 linuxPackages.hid-tmff2 linuxPackages_hardened.hid-tmff2 linuxKernel.packages.linux_6_4.hid-tmff2 linuxPackages_6_4_hardened.hid-tmff2 linuxPackages_latest.hid-tmff2 linuxPackages_6_5_hardened.hid-tmff2 linuxPackages_latest-libre.hid-tmff2 linuxPackages-libre.hid-tmff2 linuxPackages_lqx.hid-tmff2 linuxPackages_testing_bcachefs.hid-tmff2 linuxPackages_xanmod.hid-tmff2 linuxPackages_xanmod_latest.hid-tmff2 linuxPackages_zen.hid-tmff2

error: cannot find flake 'flake:None' in the flake registries
error: cannot find flake 'flake:None' in the flake registries
$ /nix/store/ggza64x1frk77rcyzlpc3nwwp5v726vf-nix-2.17.0/bin/nix-shell /home/smj/.cache/nixpkgs-review/pr-257386/shell.nix --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-257386/nixpkgs nixpkgs-overlays=/run/user/1000/tmpu27uotpy
```
