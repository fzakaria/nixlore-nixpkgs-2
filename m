From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Tue, 08 Aug 2023 06:25:21 +0000
Message-ID: <243758.c1668981290@nixpkgs.nixlore.dev>
In-Reply-To: <243758@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#issuecomment-1668981290
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested with some "ofborg building"

What I meant was, building (locally or with ofborg) a package that uses `wafHook`. `fomp` is a good example which you can try, as it has few `buildInputs` that should also be cross compiled. Cross build attributes for `fomp` are for example:

- `pkgsCross.aarch64-unknown-linux-gnu.fomp`
- `pkgsStatic.fomp`
- `pkgsCross.aarch64-unknown-linux-gnu.pkgsStatic.fomp`

See also https://nix.dev/tutorials/cross-compilation .
