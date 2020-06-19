From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: 5.1.0 -> 5.1.1
Date: Fri, 19 Jun 2020 16:23:25 +0000
Message-ID: <91010.r434202348@nixpkgs.nixlore.dev>
In-Reply-To: <91010@nixpkgs.nixlore.dev>
References: <91010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91010#pullrequestreview-434202348
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, and yay for more Go modules conversions.

```
$ nixpkgs-review pr 91010
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/91010/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.                                                      
remote: Total 6 (delta 4), reused 4 (delta 4), pack-reused 2
Unpacking objects: 100% (6/6), 748 bytes | 748.00 KiB/s, done.                                                                                                                                     From ssh://github.com/NixOS/nixpkgs     
 * [new branch]              master               -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/91010/head -> refs/nixpkgs-review/1
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-91010/nixpkgs eca6581a34563f167a9e44d6ccdb549d2850b636
Preparing worktree (detached HEAD eca6581a345)
HEAD is now at eca6581a345 Merge pull request #91097 from woffs/unicode-13
$ git merge --no-commit bda6ab599437900bf2458f11fac4d6bb17359ebd
Removing pkgs/servers/oauth2_proxy/deps.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-91010/build.nix
[4 built, 94 copied (782.3 MiB), 180.5 MiB DL]                                                                                                                                                     
https://github.com/NixOS/nixpkgs/pull/91010
1 package built:                                                                                 
oauth2_proxy        
                                                                                                 
$ nix-shell /home/matt/.cache/nixpkgs-review/pr-91010/shell.nix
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
  
[nix-shell:~/.cache/nixpkgs-review/pr-91010]$ ./results/oauth2_proxy/bin/oauth2_proxy -version
oauth2_proxy 5.1.1 (built with go1.14.4)
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
