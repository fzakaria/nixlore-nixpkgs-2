From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 12:09:42 +0000
Message-ID: <121113.c830049796@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-830049796
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Atemu, but I don't think that's the problem.
```console
$ git log -1
commit 9c5b80eaac67b3151acc59ce5f18d9027dd5a7b0 (HEAD -> zfs)
Author: fortuneteller2k <lythe1107@gmail.com>
Date:   Tue Apr 27 19:26:28 2021 +0800

    linux_xanmod: 5.11.16 -> 5.12.0
$ nix-instantiate ./nixos/release.nix -A tests.zfs.unstable
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/a1w72ryi1xq0i2ympsjhkjy5p2lwpmrl-vm-test-run-zfs-unstable.drv
/nix/store/af3120m8m1qsdwp63yimgn6qs746ba9y-vm-test-run-zfs-unstable.drv
$ nix-instantiate -A linuxPackages_xanmod.zfsUnstable.passthru.tests
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/af3120m8m1qsdwp63yimgn6qs746ba9y-vm-test-run-zfs-unstable.drv
```
No evaluation error to be seen.
