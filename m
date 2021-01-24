From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Sun, 24 Jan 2021 15:55:17 +0000
Message-ID: <110687.c766372052@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766372052
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate how you performed the transformation? What scripts did you run?

I used ripgrep to see how many times the word "stdenv" is mentioned in each nix file and filtered out the files which have `stdenv` only on one line:

```
rg -c stdenv | grep '\.nix:1$'
```

This found around 3000 files. Some of them were false positives, because they had something like the following:

```
{ stdenv, lib } : stdenv.mkDerivation {
```

These were easy to filter out via grep for `stdenv.*stdenv` and these were manually corrected.

Then I used sed to remove occurrences of `stdenv, `, `, stdenv` and `{ stdenv` and used the eval scripts [above](https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766347421) to detect where I need to revert the change.
