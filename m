From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only first Python subtest failure is reported by nix-build
Date: Sun, 28 Nov 2021 21:49:37 +0000
Message-ID: <147558.c981158234@nixpkgs.nixlore.dev>
In-Reply-To: <147558@nixpkgs.nixlore.dev>
References: <147558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147558#issuecomment-981158234
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means `subtest` behaves differently from the [`unittest` call of the same name](https://docs.python.org/3/library/unittest.html#distinguishing-test-iterations-using-subtests) and from [pytest-subtests](https://pypi.org/project/pytest-subtests/), both of which report all test failures rather than just one. If I understand correctly that's the whole point of subtests.

Does that also mean the only use is to log things, which we can already do in `assert`? Should it be removed in that case?
