From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.9.3 -> 0.10.0
Date: Thu, 17 Feb 2022 19:20:40 +0000
Message-ID: <160493.c1043327880@nixpkgs.nixlore.dev>
In-Reply-To: <160493@nixpkgs.nixlore.dev>
References: <160493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160493#issuecomment-1043327880
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 2 paths will be fetched (0.09 MiB download, 0.42 MiB unpacked):
  /nix/store/86a3k6yvp5dhh9x6sp62xyzg1handzgc-nixpkgs-review-2.6.4
  /nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev
copying path '/nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/86a3k6yvp5dhh9x6sp62xyzg1handzgc-nixpkgs-review-2.6.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From ssh://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add $HOME/.cache/nixpkgs-review/rev-ad7ab733597a3c55c1d267e3aa33685a4e0db9e1/nixpkgs dcbacb0f628f7974cf07ef4ebb4c283ecf3b7055
Preparing worktree (detached HEAD dcbacb0f628)
Updating files: 100% (29544/29544), done.
HEAD is now at dcbacb0f628 Merge pull request #160458 from helsinki-systems/fix/stc-backslashes
$ nix-env --option system x86_64-linux -f $HOME/.cache/nixpkgs-review/rev-ad7ab733597a3c55c1d267e3aa33685a4e0db9e1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff ad7ab733597a3c55c1d267e3aa33685a4e0db9e1
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f $HOME/.cache/nixpkgs-review/rev-ad7ab733597a3c55c1d267e3aa33685a4e0db9e1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
ko (0.9.3 → 0.10.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f $HOME/.cache/nixpkgs-review/rev-ad7ab733597a3c55c1d267e3aa33685a4e0db9e1/build.nix
1 package built:
ko

$ nix-shell $HOME/.cache/nixpkgs-review/rev-ad7ab733597a3c55c1d267e3aa33685a4e0db9e1/shell.nix
```
