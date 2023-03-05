From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: 1.10.1 -> 1.10.3
Date: Sun, 05 Mar 2023 06:31:35 +0000
Message-ID: <219609.c1455003890@nixpkgs.nixlore.dev>
In-Reply-To: <219609@nixpkgs.nixlore.dev>
References: <219609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219609#issuecomment-1455003890
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed to build for me personally

```
[nix-shell:~/ws/nixpkgs]$ nixpkgs-review pr 219609
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/219609/head:refs/nixpkgs-review/1
remote: Enumerating objects: 252, done.
remote: Counting objects: 100% (136/136), done.
remote: Compressing objects: 100% (28/28), done.
remote: Total 32 (delta 28), reused 7 (delta 3), pack-reused 0
Unpacking objects: 100% (32/32), 3.46 KiB | 66.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   a1240f6b4a0b..976e1e4cce00  staging               -> refs/nixpkgs-review/0
 + d3f5c0e2c8cc...d3b862c45703 refs/pull/219609/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/gabriel/.cache/nixpkgs-review/pr-219609-2/nixpkgs 976e1e4cce0004749b397106d85bfde944a78ec2
Preparing worktree (detached HEAD 976e1e4cce00)
Updating files: 100% (33824/33824), done.
HEAD is now at 976e1e4cce00 Merge staging-next into staging
$ git merge --no-commit --no-ff d3b862c457039208bd98f61cf6730dd87c0fee36
Automatic merge went well; stopped before committing as requested
error: undefined variable 'PyChromecast'

       at /home/gabriel/.cache/nixpkgs-review/pr-219609-2/nixpkgs/pkgs/applications/graphics/displaycal/default.nix:32:5:

           31|     distro
           32|     PyChromecast
             |     ^
           33|     send2trash
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /run/user/1001/tmp7nxjlwg2; }) failed to run, /run/user/1001/tmp7nxjlwg2 was stored inspection
https://github.com/NixOS/nixpkgs/pull/219609 failed to build
$ git worktree prune
```
