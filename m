From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces broken executables
Date: Sun, 25 Oct 2020 15:15:41 +0000
Message-ID: <101490.c716164199@nixpkgs.nixlore.dev>
In-Reply-To: <101490@nixpkgs.nixlore.dev>
References: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490#issuecomment-716164199
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the difference between VM's and bare metal is that the bare metal machines are on ZFS, which doesn't support `fallocate`.

It appears that the fix in https://sourceware.org/bugzilla/show_bug.cgi?id=22540 is not working for some reason on Musl.
