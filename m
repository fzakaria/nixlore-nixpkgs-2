From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All faust software fails to build: impure path in link
Date: Wed, 09 Sep 2020 16:38:21 +0000
Message-ID: <97531.c689680273@nixpkgs.nixlore.dev>
In-Reply-To: <97531@nixpkgs.nixlore.dev>
References: <97531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97531#issuecomment-689680273
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Our latest wrapper code](https://github.com/NixOS/nixpkgs/pull/93560/files) actually uses `$TMP` to detect tmpdir location... which might not be a good way now that I think of it; I haven't done any research, but `mktemp` is documented to use `$TMPDIR` which is a longer name and seems less likely to be clobbered like this.
