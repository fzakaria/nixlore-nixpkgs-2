From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Pin zeroconf dependency to 0.31
Date: Mon, 26 Jul 2021 15:12:13 +0000
Message-ID: <131477.c886789635@nixpkgs.nixlore.dev>
In-Reply-To: <131477@nixpkgs.nixlore.dev>
References: <131477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131477#issuecomment-886789635
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you testing it? I am testing with `nix-collect-garbage -d && sudo nixos-rebuild test -I nixpkgs=<path/to/local/nixpkgs> --fast`

It gives me the same error as 0.32.1, which makes sense because [the breaking change is part of the 0.31 -> 0.32 diff [1]](https://github.com/jstasiak/python-zeroconf/compare/0.31.0...0.32.0#diff-4909480d6cb6b37075c1fd8bc782ab7492ec9b665892e4da5f420fad7b97343e). This is also consistent with [description of the bug in calibre's tracker I previously linked](https://bugs.launchpad.net/calibre/+bug/1936889).

[1] Specifically, `_HAS_A_TO_Z` moved from `__init__.py` (which gets publicly exported) to `const.py` (which does not).
