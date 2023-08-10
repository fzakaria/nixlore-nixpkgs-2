From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 10 Aug 2023 07:12:49 +0000
Message-ID: <241356.c1672682435@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672682435
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, it does take the indirection through `PATH`, but that points to `/run/current-system/sw/bin`. I misinterpreted that part.
Still `/run/current-system/sw/bin` will be resolved in the changed root, so will not find the `coreutils` of the ambient system.
