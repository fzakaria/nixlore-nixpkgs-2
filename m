From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: add dconf
Date: Fri, 29 Jan 2021 10:53:02 +0000
Message-ID: <111123.c769732272@nixpkgs.nixlore.dev>
In-Reply-To: <111123@nixpkgs.nixlore.dev>
References: <111123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111123#issuecomment-769732272
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good:

```
╰─ % nix-review pr 111123
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/111123/head:refs/nixpkgs-review/1
remote: Enumerating objects: 24, done.
remote: Counting objects: 100% (24/24), done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 30 (delta 18), reused 21 (delta 16), pack-reused 6
Unpacking objects: 100% (30/30), 6.01 KiB | 279.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   3666a66ee0e..be580db895a  master                -> refs/nixpkgs-review/0
 + f56fa9538dd...84698bab23d refs/pull/111123/head -> refs/nixpkgs-review/1  (forced update)
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
$ git worktree add /home/joerg/.cache/nixpkgs-review/pr-111123/nixpkgs be580db895a17b079f2d5f040e345c78629c5f2f
Preparing worktree (detached HEAD be580db895a)
Updating files: 100% (24217/24217), done.
HEAD is now at be580db895a Merge pull request #111088 from r-ryantm/auto-update/ffuf
$ git merge --no-commit 84698bab23d02393ab24e38a1e3ddb3d9d952861
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/joerg/.cache/nixpkgs-review/pr-111123/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/111123

1 package built:
deja-dup

$ nix-shell /home/joerg/.cache/nixpkgs-review/pr-111123/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-111123]$ which deja-dup
/nix/store/fh6kfv0fjhbijms8hvcpihsf0zdy7xb3-deja-dup-42.6/bin/deja-dup

[nix-shell:~/.cache/nixpkgs-review/pr-111123]$ grep dconf /nix/store/fh6kfv0fjhbijms8hvcpihsf0zdy7xb3-deja-dup-42.6/bin/deja-dup
export GIO_EXTRA_MODULES='/nix/store/ff82al5hzs9lpdzgk8cjjzpxy6qhxx9h-dconf-0.38.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/ff82al5hzs9lpdzgk8cjjzpxy6qhxx9h-dconf-0.38.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
```
