From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pkgsMusl.firefox: fix build
Date: Wed, 14 Sep 2022 17:40:31 +0000
Message-ID: <191060.c1247098973@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060#issuecomment-1247098973
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is still an issue with dynamic linker path when running the resulting firefox. it is necessary to put /path-of-unwrapped-firefox/lib/firefox in the LD_LIBRARY_PATH manually, otherwise it will not start. i don't know why exactly.

That seems oddly familiar to something I encountered awhile back when adding LTO support. It ended up that Mozilla had a Python script that tripped up on whitespace differences from GNU readelf and LLVM readelf which in turn caused `/path-of-unwrapped-firefox/lib/firefox/dependentlibs.list` to fail to be properly generated. I contributed a fix upstream awhile back for it so it is not the issue here but I suggest looking at the contents of `dependentlibs.list` and seeing if it has a list of shared objects. If it is missing items then something in the pkgsMusl environment is breaking an assumption of [dependentlibs.py](https://searchfox.org/mozilla-central/source/toolkit/library/build/dependentlibs.py). Otherwise Firefox is failing to load `dependentlibs.list`.
