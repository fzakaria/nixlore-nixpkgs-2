From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.31 -> 1.12.33
Date: Wed, 02 Nov 2022 23:51:21 +0000
Message-ID: <198838.r1166137735@nixpkgs.nixlore.dev>
In-Reply-To: <198838@nixpkgs.nixlore.dev>
References: <198838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198838#pullrequestreview-1166137735
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nixpkgs-review pr 198838 --run 'glooctl check -x secrets'
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/198838/head:refs/nixpkgs-review/1
remote: Enumerating objects: 32244, done.
remote: Counting objects: 100% (13452/13452), done.
remote: Compressing objects: 100% (60/60), done.
remote: Total 32244 (delta 13416), reused 13409 (delta 13390), pack-reused 18792
Receiving objects: 100% (32244/32244), 27.65 MiB | 7.21 MiB/s, done.
Resolving deltas: 100% (23220/23220), completed with 3233 local objects.
From https://github.com/NixOS/nixpkgs
   13ad833a82d..9fab6b5116c  master                -> refs/nixpkgs-review/0
 + 762854f8bc2...44a83e681b3 refs/pull/198838/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/nelson/.cache/nixpkgs-review/pr-198838/nixpkgs 9fab6b5116c0a245cbdda8afcee9ded7fac9cc8d
Preparing worktree (detached HEAD 9fab6b5116c)
Updating files: 100% (32547/32547), done.
HEAD is now at 9fab6b5116c Merge pull request #197360 from yayayayaka/gitlab-15.4.3
$ git merge --no-commit --no-ff 44a83e681b36bd5691a0521ddad665894a530b35
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/nelson/.cache/nixpkgs-review/pr-198838/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/198838

1 package built:
glooctl

$ /nix/store/vm7hsbk8iilg1806px9v45q5d7djvz7c-nix-2.11.0/bin/nix-shell /home/nelson/.cache/nixpkgs-review/pr-198838/shell.nix --run glooctl check -x secrets
these 2 paths will be fetched (1.13 MiB download, 6.58 MiB unpacked):
  /nix/store/8n0vynbqbdwv1chfs3y4byf6v50pra99-readline-8.1p2
  /nix/store/rcr0k2c7yl708k264k2jb9f6zdzglbz7-bash-interactive-5.1-p16
copying path '/nix/store/8n0vynbqbdwv1chfs3y4byf6v50pra99-readline-8.1p2' from 'https://cache.nixos.org'...
copying path '/nix/store/rcr0k2c7yl708k264k2jb9f6zdzglbz7-bash-interactive-5.1-p16' from 'https://cache.nixos.org'...
Checking deployments... OK
Checking pods... OK
Checking upstreams... OK
Checking upstream groups... OK
Checking auth configs... OK
Checking rate limit configs... OK
Checking VirtualHostOptions... OK
Checking RouteOptions... OK
Checking virtual services... OK
Checking gateways... OK
Checking proxies... OK
No problems detected.
Skipping Gloo Instance check -- Gloo Federation not detected
$ git worktree prune
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
