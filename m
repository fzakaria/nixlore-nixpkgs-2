From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Mon, 21 Jun 2021 19:16:53 +0000
Message-ID: <127678.c865282025@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#issuecomment-865282025
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this does not deal with prepending multiple values:

```
{
  pkgs ? import ./. {},
}:

pkgs.runCommand "test" {
  nativeBuildInputs = [ pkgs.makeWrapper ];
} ''
  makeWrapper ${pkgs.coreutils}/bin/env $out/bin/env_test --prefix-dedup VAR : abc:def
''

```
```
$  VAR=abc:ghi:def:sdf result/bin/env_test | grep VAR
VAR=abc:def:abc:ghi:def:sdf
```

Just adding one variable is enough for the php use case, but not for PATH or XDG_DATA_DIRS for example. If we go this way it should be named `--prefix-single-dedup` or something explicit instead, and fail if the prepended value contains the separator.
