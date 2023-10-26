From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 26 Oct 2023 16:07:07 +0000
Message-ID: <176557.c1781421601@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1781421601
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it true that without merging this PR currently
one cannot override arbitrary parts of the `nodes` attribute set
of a test from nixos/tests?

  My attempts have failed.
If I import `nixos/tests/some-test.nix`, the resulting set is not suitable for reuse in `runTest`.
NixOS tests import `make-test-python.nix` right on the first line, that doesn't allow to access the original `nodes` attribute set.
