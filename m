From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 03:28:40 +0000
Message-ID: <250398.c1687360537@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#issuecomment-1687360537
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh it looks like pip goes from ~40000 -> 3089 dependants. 1924 are `python3.1{0,1}*` and 739 are `homeassistant-test*`. I have a copy of the nixpkgs-review output set if needed. That took ~8 hours of build time so I won't repeat generating it locally.

@doronbehar 
1. Regarding Sphinx package having a few contrib packages. They were added ~early on and the pattern doesn't appear to have been continued
2. Regarding the patch: seems to be arch build ecosystem specific, removed as unneeded.
3. `intersphinx` is needed for html generation, snipped out with sed + explanation comment.
4. Regarding `sphinxHook`: technically I can make it work with a few extra steps. Pip's sphinx setup is a bit non-standard? so I figure matching upstream is less likely to surprise in future than changing files to line up with the current expectations of `sphinxHook` (namely `conf.py` is in an admittedly weird place in pip source)
