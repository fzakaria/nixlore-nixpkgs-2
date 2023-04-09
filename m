From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 09 Apr 2023 19:54:36 +0000
Message-ID: <209870.c1501201452@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1501201452
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change broke xz on native armv7l-linux:
```
<.......................................>
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc

System headers and functions:
checking for fcntl.h... no
configure: error: Required header file(s) are missing.
```
I have identified the cause of this failure (7553d0fe29801938bcb280bb324b579ef9016aea) on the aarch64 community box through the following steps:
```
$ git bisect start
$ git bisect good c29ccca1a3158d7ccd38b0a82ffa3a270ab4875a
$ git bisect bad 20d94e414f823937b7886e50d98b75d40a20c316
$ git bisect run nix-build . --no-out-link -A pkgs.xz -Q --system armv7l-linux
```
