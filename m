From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Sun, 08 Nov 2020 03:34:05 +0000
Message-ID: <102763.c723525952@nixpkgs.nixlore.dev>
In-Reply-To: <102763@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#issuecomment-723525952
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the metadata sets ```broken = stdenv.isDarwin || stdenv.isAarch64;```. I was able to build this successfully on macOS by adding ```buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];```, so it may be worth doing that in this PR.
