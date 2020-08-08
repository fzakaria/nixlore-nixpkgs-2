From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.dask: 2.14.0 -> 2.22.0
Date: Sat, 08 Aug 2020 22:59:15 +0000
Message-ID: <94894.c670982695@nixpkgs.nixlore.dev>
In-Reply-To: <94894@nixpkgs.nixlore.dev>
References: <94894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94894#issuecomment-670982695
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc we don't have a good mechanism to notify build failures yet

Temporary solution, create a .nix file with the packages you care about, then attempt to build them periodically:
```
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz nix build -f packages.nix
[18.8 MiB DL]
[15:25:30] jon@jon-desktop /home/jon/projects/nixpkgs (bzip2-1.0.8-staging)
$ cat packages.nix
with import <nixpkgs> { };

[
  python3Packages.dask

]
```
