From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: remove xen as dependency
Date: Sat, 09 Jan 2021 19:55:28 +0000
Message-ID: <108882.c757358698@nixpkgs.nixlore.dev>
In-Reply-To: <108882@nixpkgs.nixlore.dev>
References: <108882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108882#issuecomment-757358698
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nixpkgs-review --run "nixpkgs-review wip"                                               
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-70d194c818fea9bc77d50f13f431f45cbcda7602-dirty-2/nixpkgs 4b0a2ac72cac7116581ce883ce2f22de08e913cd
Preparing worktree (detached HEAD 4b0a2ac72ca)
HEAD is now at 4b0a2ac72ca Merge pull request #99559 from JamieMagee/nzbhydra2
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-70d194c818fea9bc77d50f13f431f45cbcda7602-dirty-2/nixpkgs -qaP --xml --out-path --show-trace
Applying `nixpkgs` diff...
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-70d194c818fea9bc77d50f13f431f45cbcda7602-dirty-2/nixpkgs -qaP --xml --out-path --show-trace --meta
6 packages updated:
libguestfs libguestfs python3.7-guestfs python3.8-guestfs python3.9-guestfs vagrant

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-70d194c818fea9bc77d50f13f431f45cbcda7602-dirty-2/build.nix
6 packages built:
libguestfs libguestfs-with-appliance python37Packages.guestfs python38Packages.guestfs python39Packages.guestfs vagrant
```
