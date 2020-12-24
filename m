From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 24 Dec 2020 06:52:42 +0000
Message-ID: <105026.c750775861@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-750775861
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is not as dramatic for `jq` on Debian Buster, and there `x86_64` is larger, not smaller:

```
$ dpkg-deb -x jq_1.6-2.1_amd64.deb jq-amd64
$ dpkg-deb -x jq_1.6-2.1_arm64.deb jq-arm64

$ file jq-*/usr/bin/jq
jq-amd64/usr/bin/jq: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=4b72c533655b521c35df428ceb747ac8cd199646, for GNU/Linux 3.2.0, stripped
jq-arm64/usr/bin/jq: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, BuildID[sha1]=e7bdf1cd578540b4b3e71470d647f0f7be0dc247, for GNU/Linux 3.7.0, stripped

$ ls -l jq-*/usr/bin/jq
-rwxr-xr-x 1 ivan ivan 30712 Dec 10 08:24 jq-amd64/usr/bin/jq
-rwxr-xr-x 1 ivan ivan 26552 Dec 10 08:24 jq-arm64/usr/bin/jq
```
