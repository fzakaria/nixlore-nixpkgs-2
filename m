From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: 1.6.1 -> 1.6.4
Date: Sun, 18 Oct 2020 12:10:06 +0000
Message-ID: <100943.c711158581@nixpkgs.nixlore.dev>
In-Reply-To: <100943@nixpkgs.nixlore.dev>
References: <100943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100943#issuecomment-711158581
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm

I did the following checks:
- [x] nixpkgs-review pr 100943 [1]
- [x] git checkout ryantm/automatic-update/gerbera; cd nixos/tests; nix-build mediatomb.nix [2]

[1]

```
nixpkgs-review pr 100943
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/100943/head:refs/nixpkgs-review/1
$ git worktree add /home/tony/.cache/nixpkgs-review/pr-100943-1/nixpkgs 7c4305be84ae74499e1ddd9b8e97bcaaf6da0f7d
Preparing worktree (detached HEAD 7c4305be84a)
Updating files: 100% (22965/22965), done.
HEAD is now at 7c4305be84a Merge pull request #100873 from AtnNn/gtest
$ git merge --no-commit 37d6d5a32c83a7ae3a55a81c366c377fbb8b229d
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tony/.cache/nixpkgs-review/pr-100943-1/build.nix
https://github.com/NixOS/nixpkgs/pull/100943
1 package blacklisted:
tests.nixos-functions.nixos-test

1 package built:
gerbera

[0.0 MiB DL]
error: build log of '/nix/store/df26wajh32biznhf04jlpnhljq30gy3z-nixos-system-nixos-test.drv' is not available
$ nix-shell /home/tony/.cache/nixpkgs-review/pr-100943-1/shell.nix
```

[2]
```
... 37d6d5a32c8 $ nix-build mediatomb.nix
...
(0.62 seconds)
(14.08 seconds)
test script finished in 14.08s
cleaning up
(0.00 seconds)
/nix/store/mh4hg5n1g49g38zhsj1rwv88qh2dp16s-vm-test-run-mediatomb
```
everything looks fine from my end.

Cheers,
