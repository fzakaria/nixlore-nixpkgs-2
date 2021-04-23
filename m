From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Fri, 23 Apr 2021 07:39:58 +0000
Message-ID: <118757.c825461474@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-825461474
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the simplest approach would be to put it in the correct place, see https://github.com/TeX-Live/texdoc/wiki/Packaging-Texdoc 
And the correct place seems to be  `local texlive_tlpdb = get_tlroot() .. '/tlpkg/texlive.tlpdb'` (https://github.com/TeX-Live/texdoc/blob/f5ec5891c69595b181f023d90c56c22afb600438/script/texdoclib-search.tlu#L661) .
And maybe additionally one needs to set     `local tlroot = kpse.expand_path('$TEXMFROOT') -- it should be exisitng one` (https://github.com/TeX-Live/texdoc/blob/f5ec5891c69595b181f023d90c56c22afb600438/script/texdoclib-search.tlu#L33)
which is (at least for me) not set in the wrapper args but might not be necessary...

I hope this helps!
