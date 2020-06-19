From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utahfs: init at 1.0
Date: Fri, 19 Jun 2020 15:43:41 +0000
Message-ID: <91060.c646704906@nixpkgs.nixlore.dev>
In-Reply-To: <91060@nixpkgs.nixlore.dev>
References: <91060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91060#issuecomment-646704906
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds just fine:

```
[matt@servnerr-3:~/src/nixpkgs]$ nixpkgs-review pr 91060
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/91060/head:refs/nixpkgs-review/1
remote: Enumerating objects: 17, done.
remote: Counting objects: 100% (17/17), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 21 (delta 9), reused 8 (delta 8), pack-reused 4
Unpacking objects: 100% (21/21), 13.49 KiB | 767.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master               -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/91060/head -> refs/nixpkgs-review/1
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-91060/nixpkgs 4e69b0a89934d3516b72ca2175fabe85f6f540d7
Preparing worktree (detached HEAD 4e69b0a8993)
Updating files: 100% (21934/21934), done.
HEAD is now at 4e69b0a8993 Merge pull request #89744 from vojta001/traefik-indent-config
$ git merge --no-commit 816524bbc5bdc1ba427f1e5115d532d83fa9223d
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-91060/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[22 built, 19 copied (96.3 MiB), 12.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/91060
1 package built:
utahfs

[0.0 MiB DL]
$ nix-shell /home/matt/.cache/nixpkgs-review/pr-91060/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/3fd40kcri44gl9nkzn75krvh2rpgbp3n-bash-interactive-4.4-p23-dev
  /nix/store/amh412bj67yaaaiqyh58h22jp7zh8x60-readline-7.0p5
  /nix/store/gr4nh9lch6dn9axs82jmv0bbs7li4zxa-bash-interactive-4.4-p23-doc
  /nix/store/hgplspyw16amnbhlbi7qa2938w8i0rz6-bash-interactive-4.4-p23
  /nix/store/hrni2kgw4m661b65h3lv28hvbp79az24-bash-interactive-4.4-p23-man
  /nix/store/wd9xmxvsv5gfd71c1c7mxja92wlprbhl-bash-interactive-4.4-p23-info
copying path '/nix/store/gr4nh9lch6dn9axs82jmv0bbs7li4zxa-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/wd9xmxvsv5gfd71c1c7mxja92wlprbhl-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/hrni2kgw4m661b65h3lv28hvbp79az24-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/amh412bj67yaaaiqyh58h22jp7zh8x60-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/hgplspyw16amnbhlbi7qa2938w8i0rz6-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/3fd40kcri44gl9nkzn75krvh2rpgbp3n-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-91060]$ ./results/utahfs/bin/utahfs-server -h
Usage of ./results/utahfs/bin/utahfs-server:
  -cfg string
        Location of the server's config file. (default "./utahfs.yaml")
  -metrics-addr string
        Address to serve metrics on. (default "localhost:3003")
  -server-addr string
        Address to expose server on. (default "0.0.0.0:3002")

```
