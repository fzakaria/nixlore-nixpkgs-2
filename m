From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cross-compiled armv7l programs can't get stdout and stderr, causing segfaults
Date: Sat, 30 Oct 2021 02:53:50 +0000
Message-ID: <143791.c955134294@nixpkgs.nixlore.dev>
In-Reply-To: <143791@nixpkgs.nixlore.dev>
References: <143791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143791#issuecomment-955134294
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that systemd's `coredumpctl` may not work on cross-compiled systems without patching the kernel because the cross-compiled Nix store path of `systemd-coredump` put into `kernel.core_pattern` overflows [CORENAME_MAX_SIZE](https://github.com/torvalds/linux/blob/a4f7fae10169cf626bb83e97f229ee78c71ceea8/include/linux/binfmts.h#L12) which allows only 128 chars in `kernel.core_pattern`.
Note also that `lddtree` (from `pax-utils`) is missing a fix because it wants `/bin/bash`.
