From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.twill: 3.0.1 -> 3.0.2
Date: Tue, 19 Apr 2022 04:10:13 +0000
Message-ID: <168271.c1101973527@nixpkgs.nixlore.dev>
In-Reply-To: <168271@nixpkgs.nixlore.dev>
References: <168271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168271#issuecomment-1101973527
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, https://github.com/NixOS/nixpkgs/pull/168271#issuecomment-1095238218 was a bit misleading.
I can still not run results from `nixpkgs-review pr 168271` but I can run by specifying `--package python3Package.twill`

```
[alice@applePrincess:~/work/nixpkgs]$ nixpkgs-review pr 168271 --package python39Packages.twill
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/168271/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 4 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (4/4), 2.49 KiB | 2.49 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   4de6cbc9047..0738f429844  master                -> refs/nixpkgs-review/0
 + 69fd3acf9ee...7ff4a7e624c refs/pull/168271/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-168271-1/nixpkgs 0738f4298448b24885382783819881f926431b59
Preparing worktree (detached HEAD 0738f429844)
Updating files: 100% (30212/30212), done.
HEAD is now at 0738f429844 Merge pull request #169263 from aidalgol/emacs-header-file-mode
$ git merge --no-commit --no-ff 7ff4a7e624c91fab45555117d8adbdda8a781362
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-168271-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/168271

1 package built:
python39Packages.twill

$ nix-shell /home/alice/.cache/nixpkgs-review/pr-168271-1/shell.nix
these 4 paths will be fetched (0.55 MiB download, 2.67 MiB unpacked):
  /nix/store/7b2vmi7cq7lzw8g6kaihzg2kyilj4slm-bash-interactive-5.1-p16-dev
  /nix/store/9pxskbhf92x9cxvg87nbzw2q1kmkrym6-bash-interactive-5.1-p16-info
  /nix/store/f2fnhhjanmxganm3xa5inwgvi6wj2ran-bash-interactive-5.1-p16-doc
  /nix/store/zghsxxqb2gyz460q4r7jfdc2lpg3rgjw-bash-interactive-5.1-p16-man
copying path '/nix/store/f2fnhhjanmxganm3xa5inwgvi6wj2ran-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/9pxskbhf92x9cxvg87nbzw2q1kmkrym6-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/zghsxxqb2gyz460q4r7jfdc2lpg3rgjw-bash-interactive-5.1-p16-man' from 'https://cache.nixos.org'...
copying path '/nix/store/7b2vmi7cq7lzw8g6kaihzg2kyilj4slm-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-168271-1]$ ./
logs/    nixpkgs/ results/ 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-1]$ ./results/python39Packages.twill/
bin/         lib/         nix-support/ 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-1]$ ./results/python39Packages.twill/bin/twill

 -= Welcome to twill =-

current page:  *empty page* 
>> 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-1]$ ./results/python39Packages.twill/bin/^C

[nix-shell:~/.cache/nixpkgs-review/pr-168271-1]$ exit
exit
$ git worktree prune


[alice@applePrincess:~/work/nixpkgs]$ nixpkgs-review pr 168271 --package python310Packages.twill
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/168271/head:refs/nixpkgs-review/1
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-168271-2/nixpkgs 0738f4298448b24885382783819881f926431b59
Preparing worktree (detached HEAD 0738f429844)
Updating files: 100% (30212/30212), done.
HEAD is now at 0738f429844 Merge pull request #169263 from aidalgol/emacs-header-file-mode
$ git merge --no-commit --no-ff 7ff4a7e624c91fab45555117d8adbdda8a781362
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-168271-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/168271

1 package built:
python310Packages.twill

$ nix-shell /home/alice/.cache/nixpkgs-review/pr-168271-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-168271-2]$ ./results/python310Packages.twill/bin/twill

 -= Welcome to twill =-

current page:  *empty page* 
>> 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-2]$ exit
exit
$ git worktree prune

[alice@applePrincess:~/work/nixpkgs]$ nixpkgs-review pr 168271 --package python3Packages.twill
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/168271/head:refs/nixpkgs-review/1
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-168271-3/nixpkgs 0738f4298448b24885382783819881f926431b59
Preparing worktree (detached HEAD 0738f429844)
Updating files: 100% (30212/30212), done.
HEAD is now at 0738f429844 Merge pull request #169263 from aidalgol/emacs-header-file-mode
$ git merge --no-commit --no-ff 7ff4a7e624c91fab45555117d8adbdda8a781362
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-168271-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/168271

1 package built:
python3Packages.twill

$ nix-shell /home/alice/.cache/nixpkgs-review/pr-168271-3/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-168271-3]$ ./results/python3Packages.twill/
bin/         lib/         nix-support/ 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-3]$ ./results/python3Packages.twill/bin/
twill                twill-fork           .twill-fork-wrapped  .twill-wrapped       

[nix-shell:~/.cache/nixpkgs-review/pr-168271-3]$ ./results/python3Packages.twill/bin/twill

 -= Welcome to twill =-

current page:  *empty page* 
>> 

[nix-shell:~/.cache/nixpkgs-review/pr-168271-3]$ 
exit
$ git worktree prune


```

so change itself looks good to me.
