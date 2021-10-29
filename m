From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Fri, 29 Oct 2021 06:22:59 +0000
Message-ID: <143097.c954462584@nixpkgs.nixlore.dev>
In-Reply-To: <143097@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-954462584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this PR [broke](https://hydra.nixos.org/build/156901116) one test on `coreutils-prefixed` + aarch64-linux.
```
FAIL: tests/misc/cut-huge-range
===============================

FAIL tests/misc/cut-huge-range.sh (exit status: 1)
```
I reproduced the issue on the community box and also retried the two unprefixed builds and x86_64-linux builds, and all seems reproducible with failure only in this single combination.  So far I have no idea why it happens and why `--program-prefix=g` apparently makes a difference here.
