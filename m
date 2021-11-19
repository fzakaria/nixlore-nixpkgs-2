From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmbootstrap: 1.30.0 -> 1.39.0
Date: Fri, 19 Nov 2021 17:31:01 +0000
Message-ID: <146576.c974267651@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974267651
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the darwin-arm64 is a problem in [pm arch mapping](https://gitlab.com/postmarketOS/pmbootstrap/-/blob/master/pmb/parse/arch.py) which seems like a part of pmb itself rather anything wrong with the test suite? I think according to [ZHF](https://github.com/NixOS/nixpkgs/issues/144627) you can do:

` broken = stdenv.isDarwin && stdenv.isAarch64;`
