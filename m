From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 26 Jan 2023 12:40:20 +0000
Message-ID: <209870.c1404947845@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1404947845
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added commit c2233440b97fe6a1f0f2cbceabcd30143b28251e in case #206907 merges first.  This factors the external bootstrap machinery out of `gcc/11` and allows enabling it on `gcc12` as well.  It causes no change to eval for `gcc11`-based `stdenv`:

```
$ nix-instantiate . -A stdenv
/nix/store/ac9lv1v51jdx32xrmqmq68q7xhh6s207-stdenv-linux.drv
$ git switch --detach HEAD^
$ nix-instantiate . -A stdenv
/nix/store/ac9lv1v51jdx32xrmqmq68q7xhh6s207-stdenv-linux.drv
```
