From: "jesseDMoore1994" <jesseDMoore1994@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Fri, 24 Feb 2023 00:10:53 +0000
Message-ID: <212049.c1442603160@nixpkgs.nixlore.dev>
In-Reply-To: <212049@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#issuecomment-1442603160
X-GitHub-Login: jesseDMoore1994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out `pytestCheckHook`, that's a cool helper.

I think I tracked down why the typesafety tests are failing, or at least why a large number of them are. We would get further if we  could pin back mypy. This [commit](https://github.com/dry-python/returns/commit/a2f0e980050541ac37caaedd167824bd098751a6) seems to be fixing the same tests that are failing and updating the mypy version. In our case we are building the 0.19.0 version of the tests that want mypy v0.931 but get the nixpkgs version of v0.991.
