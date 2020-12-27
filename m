From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Sun, 27 Dec 2020 08:02:30 +0000
Message-ID: <106617.c751438119@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-751438119
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any upstream issues or do we know why we're running into this when it's working fine for other distros? Is our readelf any different from what they use?

There is now, [bmo#1684291](https://bugzilla.mozilla.org/show_bug.cgi?id=1684291). Seems that the LTO supporting `stdenv` provides a symlink of `readelf` to `llvm-readelf` (or is that part of the LLVM binutils package/PATH priority?). Anyway, it really should not matter since `llvm-readelf` is supposed to provide GNU style output by default; however, Firefox's `dependentlibs.py` is sensitive to some trivial white-space discrepancy that causes the script to fail.

I suppose this also means if there is a way to make stdenv provide readelf from GNU binutils the patches could be dropped. (Or default to GNU binutils in general.)
