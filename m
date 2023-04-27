From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:53:42 +0000
Message-ID: <228374.c1525467724@nixpkgs.nixlore.dev>
In-Reply-To: <228374@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#issuecomment-1525467724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is that triples do not encode _absence_ of libc.

That is a much clearer way of putting it, but I think it's moot: for binaries with no libc that aren't kernels, this field still encodes the ABI.

> the only place where we want to diverge from normal MSVC Windows is where we need to accomodate not having a libc

The distinctive part of UEFI is its calling convention, i.e. its ABI.

Are you sure that UEFI's calling convention is exactly identical to Windows'?  On [ARM it is definitely totally different](https://wiki.osdev.org/UEFI#Calling_Conventions).
