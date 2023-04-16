From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: bump version, adjust sha256, drop esversion 6.8.21 support
Date: Sun, 16 Apr 2023 23:32:53 +0000
Message-ID: <226544.c1510518470@nixpkgs.nixlore.dev>
In-Reply-To: <226544@nixpkgs.nixlore.dev>
References: <226544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226544#issuecomment-1510518470
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 32, done.
remote: Counting objects: 100% (32/32), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 18 (delta 14), reused 10 (delta 7), pack-reused 0
Unpacking objects: 100% (18/18), 2.30 KiB | 33.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   ed7e3a25a9d..bebf8d36831  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/yamashita/.cache/nixpkgs-review/rev-8050381a438cf3a35ff0260c08e6c137dbfafaa8/nixpkgs bebf8d368312b50238bd38ee657135efc40cf681
Preparing worktree (detached HEAD bebf8d36831)
Updating files: 100% (34536/34536), done.
HEAD is now at bebf8d36831 Merge pull request #226391 from marsam/add-dot-language-server
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/yamashita/.cache/nixpkgs-review/rev-8050381a438cf3a35ff0260c08e6c137dbfafaa8/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 8050381a438cf3a35ff0260c08e6c137dbfafaa8
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/yamashita/.cache/nixpkgs-review/rev-8050381a438cf3a35ff0260c08e6c137dbfafaa8/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
3 packages added:
elasticsearchPlugins.analysis-kuromoji (init at 7.17.4) elasticsearchPlugins.analysis-lemmagen (init at 7.17.4) elasticsearchPlugins.search-guard (init at 7.17.4-53.4.0)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/yamashita/.cache/nixpkgs-review/rev-8050381a438cf3a35ff0260c08e6c137dbfafaa8/build.nix
3 packages built:
elasticsearchPlugins.analysis-kuromoji elasticsearchPlugins.analysis-lemmagen elasticsearchPlugins.search-guard

$ /nix/store/cdp41mfxwl70922ffs1zrnn1lfp8lrag-nix-2.13.3/bin/nix-shell /Users/yamashita/.cache/nixpkgs-review/rev-8050381a438cf3a35ff0260c08e6c137dbfafaa8/shell.nix
