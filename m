From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Nixpkgs execution bit sensitivity
Date: Thu, 12 Oct 2023 12:20:20 +0000
Message-ID: <260672.c1759496390@nixpkgs.nixlore.dev>
In-Reply-To: <260672@nixpkgs.nixlore.dev>
References: <260672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260672#issuecomment-1759496390
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Details

When evaluating nix in comparision from an file `test` created in `ntfs` vs `ntfs3`:
```
touch test
nix-build --expr '(import <nixpkgs> {}).runCommand "oof" {} "echo ${./test}"'
````

ntfs-3g:
```
[...]
/nix/store/is633vmp10dk4v3mmi3vfls0zj99bz19-test
[...]
```
ntfs3:
```
[...]
/nix/store/vd14zxkay784callbkhnmd88qv3p2rip-test
[...]
```
path from `ntfs3` matches eval path in `ext4` when using the same procedure
