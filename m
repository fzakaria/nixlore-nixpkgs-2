From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bazel runtime dependencies in PATH
Date: Fri, 24 Jun 2022 16:16:53 +0000
Message-ID: <177507.c1165727338@nixpkgs.nixlore.dev>
In-Reply-To: <177507@nixpkgs.nixlore.dev>
References: <177507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177507#issuecomment-1165727338
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the tests were working for two reasons:
- `python3` and `which` were specified in the `buildInputs` of the tests. So [this commit](https://github.com/NixOS/nixpkgs/pull/177507/commits/934ad0d729ba3fbec6cf4d78dc600510ded30fab) removes them and now the wrapper is necessary for the tests to pass.
- The tests without `nixHacks` were actually running Bazel 3, so I explicitelly passed the `bazel = bazel_self` argument to fix this.
