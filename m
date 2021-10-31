From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 20:35:06 +0000
Message-ID: <144037.c955787238@nixpkgs.nixlore.dev>
In-Reply-To: <144037@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#issuecomment-955787238
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results of `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p nixpkgs-review --run "nixpkgs-review pr 144037"` call:

``` console
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/144037/head:refs/nixpkgs-review/1
remote: Enumerating objects: 33, done.
remote: Counting objects: 100% (27/27), done.
remote: Compressing objects: 100% (16/16), done.
remote: Total 33 (delta 18), reused 11 (delta 11), pack-reused 6
Unpacking objects: 100% (33/33), 141.49 KiB | 1.14 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   d2aa37c51ad..5e39406e007  master     -> refs/nixpkgs-review/0
$ git worktree add /home/wenzel/.cache/nixpkgs-review/pr-144037-1/nixpkgs 5e39406e007277fafc3c7fcbe3eae5d0490d6a25
Preparing worktree (detached HEAD 5e39406e007)
Updating files: 100% (28630/28630), done.
HEAD is now at 5e39406e007 Merge pull request #143938 from r-ryantm/auto-update/python38Packages.aenum
$ nix-env --option system x86_64-linux -f /home/wenzel/.cache/nixpkgs-review/pr-144037-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 0376c13543abd78cda68b08911dc27097f4c12a5
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/wenzel/.cache/nixpkgs-review/pr-144037-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
MarbleMarcher (init at 2019-04-22)

warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/wenzel/.cache/nixpkgs-review/pr-144037-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/144037

1 package built:
MarbleMarcher

$ nix-shell /home/wenzel/.cache/nixpkgs-review/pr-144037-1/shell.nix
querying info about '/nix/store/07fzcdh37aa0gypf14rlhh67wbxp75rd-bash-interactive-5.1-p8-info' on 'https://cache.nixos.org'...
querying info about '/nix/store/131aq7qch2h8cd96nfqami97hq0kvhlk-bash-interactive-5.1-p8-man' on 'https://cache.nixos.org'...
querying info about '/nix/store/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic-bash-interactive-5.1-p8-doc' on 'https://cache.nixos.org'...
querying info about '/nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/07fzcdh37aa0gypf14rlhh67wbxp75rd.narinfo'...
downloading 'https://cache.nixos.org/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c.narinfo'...
downloading 'https://cache.nixos.org/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic.narinfo'...
downloading 'https://cache.nixos.org/131aq7qch2h8cd96nfqami97hq0kvhlk.narinfo'...
these 4 paths will be fetched (0.55 MiB download, 2.67 MiB unpacked):
  /nix/store/07fzcdh37aa0gypf14rlhh67wbxp75rd-bash-interactive-5.1-p8-info
  /nix/store/131aq7qch2h8cd96nfqami97hq0kvhlk-bash-interactive-5.1-p8-man
  /nix/store/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic-bash-interactive-5.1-p8-doc
  /nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev
copying path '/nix/store/4fhkpf5cag2r0lwzhhfk9gv57h7yjyic-bash-interactive-5.1-p8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/hkwbmwg2bzhrrjvwc1xassxcfy0ci76c-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/07fzcdh37aa0gypf14rlhh67wbxp75rd-bash-interactive-5.1-p8-info' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/04m3rmxhlgn9kmnpg1qa25ak8qgnhjz73f7hdgppany1ww26zjpb.nar.xz'...
copying path '/nix/store/131aq7qch2h8cd96nfqami97hq0kvhlk-bash-interactive-5.1-p8-man' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/1j5696wrdljiw3kh4jynqhv275kn5qzdpxpkclw6vqx5d6azg8y1.nar.xz'...
downloading 'https://cache.nixos.org/nar/0r02jy5bmdl5gvflmm9yq3aqa12zbv4hkkv1lqhm6ps49xnxlq6c.nar.xz'...
downloading 'https://cache.nixos.org/nar/1zp7nj549kd9ykrw3jgd3lxmhf0rarvvb3cb40hhv3r5sn622lm0.nar.xz'...

[nix-shell:~/.cache/nixpkgs-review/pr-144037-1]$
```
