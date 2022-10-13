From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Thu, 13 Oct 2022 13:59:33 +0000
Message-ID: <195744.c1277660290@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1277660290
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't buid for me, I get:
```
nixpkgs-review pr 195744
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/195744/head:refs/nixpkgs-review/1
remote: Enumerating objects: 24944, done.
remote: Counting objects: 100% (9608/9608), done.
remote: Compressing objects: 100% (381/381), done.
remote: Total 24944 (delta 9373), reused 9364 (delta 9198), pack-reused 15336
Receiving objects: 100% (24944/24944), 20.20 MiB | 8.78 MiB/s, done.
Resolving deltas: 100% (17750/17750), completed with 2510 local objects.
From https://github.com/NixOS/nixpkgs
   f71b215225d..652d76837ac  master                -> refs/nixpkgs-review/0
 + 7f85186f617...23ecb722e4b refs/pull/195744/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-195744/nixpkgs 652d76837acff4bb2951fbe2bdfae4bc86075f8a
Preparing worktree (detached HEAD 652d76837ac)
Updating files: 100% (32265/32265), done.
HEAD is now at 652d76837ac Merge pull request #195776 from bobby285271/pantheon-patch-update
$ git merge --no-commit --no-ff 23ecb722e4bd8cd67db5452b9b379f1dc254debc
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-195744/build.nix
error: builder for '/nix/store/n1cg9zx2acv6w784xfd4jik8yx8qm77b-review-shell.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/rzh41hv0w6vglydmx36ad22kqdd6fska-qtbase-6.4.0-dev
       >     /nix/store/nlviw38mbi7hjwgxxs0nv844qpak78b1-qtbase-5.15.6-dev
       For full logs, run 'nix log /nix/store/n1cg9zx2acv6w784xfd4jik8yx8qm77b-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/195744

2 packages built:
qutebrowser qutebrowser-qt6

$ /nix/store/27fmjjffj4qi2rs2kamizq51qj44s5fb-nix-2.11.0/bin/nix-shell /home/bart/.cache/nixpkgs-review/pr-195744/shell.nix
Error: detected mismatched Qt dependencies:
    /nix/store/rzh41hv0w6vglydmx36ad22kqdd6fska-qtbase-6.4.0-dev
    /nix/store/nlviw38mbi7hjwgxxs0nv844qpak78b1-qtbase-5.15.6-dev
$ git worktree prune
```
