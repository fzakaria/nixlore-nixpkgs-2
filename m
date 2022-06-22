From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 22 Jun 2022 19:41:12 +0000
Message-ID: <168413.c1163530081@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1163530081
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims `epson-escpr2` was broken by [97c4382](https://github.com/NixOS/nixpkgs/commit/97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be) `fixLibtool(): patch ./configure, add file to common-path.nix`:

Ugh, this is another case of a package fooling `setup.sh` into using the `busybox` version of a command.  In this case, `mktemp`:

```
$ busybox mktemp --help
BusyBox v1.35.0 () multi-call binary.

Usage: mktemp [-dt] [-p DIR] [TEMPLATE]

Create a temporary file with name based on TEMPLATE and print its name.
TEMPLATE must end with XXXXXX (e.g. [/dir/]nameXXXXXX).
```

Notice the special requirement on the number of `X`es.
