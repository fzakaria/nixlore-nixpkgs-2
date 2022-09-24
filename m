From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin-framework: init at 0.5.0
Date: Sat, 24 Sep 2022 13:36:52 +0000
Message-ID: <192749.c1256971230@nixpkgs.nixlore.dev>
In-Reply-To: <192749@nixpkgs.nixlore.dev>
References: <192749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192749#issuecomment-1256971230
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to get full logs for why the build failed, but I do get a hash mismatch

```
λ nix run nixpkgs#nixpkgs-review pr 192749
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/192749/head:refs/nixpkgs-review/1
$ git worktree add /Users/booklearner/.cache/nixpkgs-review/pr-192749-1/nixpkgs 0c4f32938adefd9877d8ed93d02ad5a4aa564af2
Preparing worktree (detached HEAD 0c4f32938ad)
Updating files: 100% (31927/31927), done.
HEAD is now at 0c4f32938ad Merge pull request #192161 from techknowlogick/consul-1131
$ git merge --no-commit --no-ff 28fe981265ca706d452516a66fee48e821506738
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/booklearner/.cache/nixpkgs-review/pr-192749-1/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/mm7gg80by596cbhbbhrknw8g5jcpizlc-source.drv':
         specified: sha256-UJiUXzbdvntzsIZ6bB69tiLR++S4I37f1+lcK1jqWxA=
            got:    sha256-Uxp7KQqhRn35R7D+PFarFq3zhG3ly7CuKUOsIhh3yaY=
error: 1 dependencies of derivation '/nix/store/r14jmjc8ac1ikan9j04fli7h2qd075jp-spin-framework-0.5.0-vendor.tar.gz.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6n9c3ziqxb7mcn3bwjsjmdi08ykr5ik5-spin-framework-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8l8bmafjwp1ini7lwms87y7dbr9nnsa5-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/192749

1 package failed to build:
spin-framework

error: build log of '/nix/store/6n9c3ziqxb7mcn3bwjsjmdi08ykr5ik5-spin-framework-0.5.0.drv' is not available
error: build log of '/nix/store/kkmgq66b944wah02nmlqfrzncp0fgh2h-spin-framework-0.5.0' is not available
```
