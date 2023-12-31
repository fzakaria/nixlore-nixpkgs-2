From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tiff: does not consistently convert UTF-8 quotes to ASCII in docs
Date: Sun, 31 Dec 2023 18:36:18 +0000
Message-ID: <230283.c1873013919@nixpkgs.nixlore.dev>
In-Reply-To: <230283@nixpkgs.nixlore.dev>
References: <230283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230283#issuecomment-1873013919
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm 90% sure this failure was caused by the html/man pages being built in parallel while sharing a sphinx doctree. My understanding is that one builder (html) uses the smartquotes transformation, the other (man) doesn't, and both builders try to write that result to the doctree in parallel, causing the nondeterminism. This was actually [fixed by libtiff upstream in their cmake configuration](https://gitlab.com/libtiff/libtiff/-/blob/master/doc/CMakeLists.txt?ref_type=heads#L77-78), but we don't use that in nixpkgs because it doesn't support cross compile as well as the autotools configuration does [(or at least that was the case two years ago)](https://github.com/NixOS/nixpkgs/pull/129687).

This is a known issue with sphinx:
sphinx-doc/sphinx#3967
sphinx-doc/sphinx#4371
sphinx-doc/sphinx#2946

The only problem with that hypothesis is that I can't reproduce the bug. I also can't find anything that would have fixed this. Not in libtiff, not in sphinx, not in docutils. If it pops up again, I can report it upstream and send a patch.
