From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Fri, 13 Aug 2021 16:20:46 +0000
Message-ID: <113713.c898576626@nixpkgs.nixlore.dev>
In-Reply-To: <113713@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#issuecomment-898576626
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `packages.json` using

`[nix-shell:~/.cache/nixpkgs-review/pr-113713-1/nixpkgs]$ nix-build pkgs/top-level/release.nix -A tarball`

and compared it to latest master https://hydra.nixos.org/build/149921732#tabs-summary

number of packages

PR 113713:
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages.json
76881
```

master:
```
[davidak@gaming:~/Downloads]$ jq '.packages | length' packages.json
71674
```

diff
```
[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages.json > packages.txt

[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages-master.json > packages-master.txt

[davidak@gaming:~/Downloads]$ diff packages-master.txt packages.txt
```
https://gist.github.com/davidak/daca412ac5557e5fafa75726f241bbc9/edit

So this PR does not break the previous behavior and also adds `emacs27Packages` back. But that syntax is deprecated in https://github.com/NixOS/nixpkgs/pull/107152.

> The previous versioned names emacs*Packages have been moved to
> aliases.nix and are now considered deprecated in favour of emacs*.pkgs.

cc @adisbladis
