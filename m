From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: 1.15.0 -> 1.15.1
Date: Sun, 18 Sep 2022 11:28:00 +0000
Message-ID: <191674.c1250249729@nixpkgs.nixlore.dev>
In-Reply-To: <191674@nixpkgs.nixlore.dev>
References: <191674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191674#issuecomment-1250249729
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny my local NixOS run was successful -- no panic

```console
$ nixpkgs-review pr 191674                              
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/191674/head:refs/nixpkgs-review/1
$ git worktree add $HOME/.cache/nixpkgs-review/pr-191674-2/nixpkgs 450920044d8b5576dd9d803ac2961ab7dfe6d0c3
Preparing worktree (detached HEAD 450920044d8)
Updating files: 100% (31863/31863), done.
HEAD is now at 450920044d8 Merge pull request #191695 from fabaff/pyeight-bump
$ git merge --no-commit --no-ff 342c9af88ce04d6339a67fb5a36a0e92c323cdce
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f $HOME/.cache/nixpkgs-review/pr-191674-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/191674

1 package built:
lightningcss

$ /nix/store/3h985ga4wbpnpvi0llvbamhva69wl2k2-nix-2.11.0/bin/nix-shell /home/toastal/.cache/nixpkgs-review/pr-191674-2/shell.nix


[nix-shell:~/.cache/nixpkgs-review/pr-191674-2]$ results/lightningcss/bin/lightningcss --version
lightningcss 1.0.0-alpha.34


[nix-shell:~/.cache/nixpkgs-review/pr-191674-2]$ cat report.json | jq
{
  "blacklisted": [],
  "broken": [],
  "built": [
    "lightningcss"
  ],
  "failed": [],
  "non-existant": [],
  "pr": 191674,
  "system": "x86_64-linux",
  "tests": []
}
```
