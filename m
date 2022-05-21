From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: separateDebugInfo = true
Date: Sat, 21 May 2022 12:49:22 +0000
Message-ID: <173057.c1133628921@nixpkgs.nixlore.dev>
In-Reply-To: <173057@nixpkgs.nixlore.dev>
References: <173057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173057#issuecomment-1133628921
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are on
* the grub1 test, which should not be impacted by this change
* simpleUefiGrubSpecialisation which fails on hydra https://hydra.nixos.org/build/177754537/log, a failure that I cannot even reproduce locally because of a deadlock in nix
```
subtest: Perform the installation
machine: must succeed: nixos-install < /dev/null >&2
machine # copying channel...
machine # querying info about missing paths...
machine # starting pool of 24 threads
machine # checking substituter 'local' for path '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM'
machine # this path will be fetched (0.00 MiB download, 111.99 MiB unpacked):
machine #   /nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': created
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': woken up
machine # querying info about missing paths...
machine # starting pool of 24 threads
machine # checking substituter 'local' for path '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM'
machine # entered goal loop
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': init
machine # acquiring write lock on '/mnt/nix/var/nix/temproots/1160'
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': trying next substituter
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': all references realised
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': woken up
machine # substitution of '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM': trying to run
machine # waiting for children
machine # copying path '/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM' to 'local'...
machine # locking path '/mnt/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM'
machine # lock acquired on '/mnt/nix/store/1giyv268xaf2b2r8imqhv48x3r47b9qj-nixos-22.05.git.efea022d6feM.lock'
<HANG FOR SEVERAL MINUTES>
```
