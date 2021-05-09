From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycflow2dot: init at 0.2.3
Date: Sun, 09 May 2021 19:06:35 +0000
Message-ID: <122307.c835865438@nixpkgs.nixlore.dev>
In-Reply-To: <122307@nixpkgs.nixlore.dev>
References: <122307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122307#issuecomment-835865438
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odd, python2.pkgs.pycflow2dot fails in a pure shell
`TypeError: decode() argument 1 must be string, not None`
seems to come from [here](https://github.com/johnyf/pycflow2dot/blob/master/pycflow2dot/pycflow2dot.py#L43) (no default locale?)
this issue does not occur in my regular environment (sway)
nor does it in the build environment, which has `LANG=C.UTF-8`
setting `LANG=C.UTF-8` in the pure shell resolves this, not sure how to apply this knowledge to the package though
