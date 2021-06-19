From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Sat, 19 Jun 2021 10:33:03 +0000
Message-ID: <118757.c864388080@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-864388080
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch where the `texdoc` package works:
https://github.com/NixOS/nixpkgs/compare/master...xworld21:texlive-texdoc-data-tlpdb-lua?expand=1#diff-78dd1e8609118bb30c483b837f017110017218a9b7c388887a9c0ed0aa823f36R60
Rather than shipping `texlive.tlpdb`, I have used [these instructions](https://github.com/TeX-Live/texdoc#generating-a-pre-hashed-cache-file) to generate `Data.tlpdb.lua`, which is a lot smaller (1.8M vs 17M). `texdoc` generates that cache on its first run anyway.

The only problem is that `Data.tlpdb.lua` is not reproducible. I have reported the reproducibility issue upstream, and for now I have added a patch so that we can keep the fixed hash.

I haven't done anything about the man pages, so you still need to use `pkgFilter` carefully.

Edit: the texdoc maintainers were incredibly quick and added the patch upstream, so I have made a PR now.
