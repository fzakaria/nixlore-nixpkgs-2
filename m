From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:52:23 +0000
Message-ID: <230387.r1415919134@nixpkgs.nixlore.dev>
In-Reply-To: <230387@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#pullrequestreview-1415919134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another more general point I am wondering about if the common expression shouldn't be a function that returns a package function. That way we could have a distinction between overrideable inputs (e.g. `monorepoSrc` and arguments that just customize the common expression (like `patches`), but are not an interface, really.

This could also save us extreme version comparison awkwardness. An example for this could be GHC's `common-hadrian.nix` or the SBCL common expression.
