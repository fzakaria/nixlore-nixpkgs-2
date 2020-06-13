From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sat, 13 Jun 2020 10:13:39 +0000
Message-ID: <89793.c643602293@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-643602293
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really stuck on systemd...
> This involves more work than you probably imagine right now.

I never thought systemd could brake so badly xD

It fails to start a lot a services like `journald`, `logind` or `udevd` with error code 127.
It seems related to binutils, as it has the same behavior compiled with `gcc9` and `gcc10`.

Here is a [`strace systemctl restart systemd-journald`](https://www.termbin.com/8lxz) on a minimal VM. I don't know why it is failing.
