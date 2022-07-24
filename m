From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 24 Jul 2022 08:45:26 +0000
Message-ID: <182058.c1193274264@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1193274264
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that if the root cause of the problem in this PR is some kind of name-collision, it would be in whatever merges these entry points together.

I think all of merging happens right within `pkgs/top-level/release.nix` expression. It's a `let jobs = { stdenvBootstrapTools =  ... } // (mapTestOn ((packagePlatforms pkgs) // { ... } in jobs` expression.

I guess `(mapTestOn ((packagePlatforms pkgs)` is what overrides initially locally defined `stdenvBootstrapTools`.
