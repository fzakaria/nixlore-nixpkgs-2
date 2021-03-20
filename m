From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash_5 fails on hydra but succeeds locally
Date: Sat, 20 Mar 2021 19:59:33 +0000
Message-ID: <115177.c803455399@nixpkgs.nixlore.dev>
In-Reply-To: <115177@nixpkgs.nixlore.dev>
References: <115177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115177#issuecomment-803455399
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a nondeterministic failure. I just saw it happen locally, but I reran the same build and it succeeded. I think I figured out why—note the following difference between the `bash` log and the `bash_5` log.

`bash`:

```
applying patch /nix/store/d6a4ngpmijv1sk5q7al7ka2lhy8m5ryc-pgrp-pipe-4.4.patch
patching file ./configure
patching file ./configure.ac
```

`bash_5`:

```
applying patch /nix/store/hr5f8216rr5dzbl4ib4gzl76yp4bbrip-pgrp-pipe-5.1.patch
patching file ./configure
Hunk #1 succeeded at 20407 with fuzz 2 (offset 4095 lines).
Not setting time of file ./configure (time mismatch)
patching file ./configure.ac
Hunk #1 succeeded at 1159 with fuzz 2 (offset 51 lines).
Not setting time of file ./configure.ac (time mismatch)
```

The 4.4 patch applies cleanly with matched timestamps, so `configure` and `configure.ac` get their timestamps set to the ones in the patch file, with `configure` getting a significantly newer timestamp than `configure.ac`. But the 5.1 patch applies with mismatched timestamps, so `configure` and `configure.ac` both get their timestamps set to the current time, in that order. It’s then up to rounding whether this rule in `Makefile.in` gets triggered:

```make
# comment out for distribution
$(srcdir)/configure:	$(srcdir)/configure.ac $(srcdir)/aclocal.m4 $(srcdir)/config.h.in
	cd $(srcdir) && autoconf
```

This patch was added in #77196 (cc @raboof @FRidh).
