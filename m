From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildLuaPackage: enable __structuredAttrs rocks
Date: Mon, 24 Apr 2023 13:51:15 +0000
Message-ID: <224553.c1520200216@nixpkgs.nixlore.dev>
In-Reply-To: <224553@nixpkgs.nixlore.dev>
References: <224553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224553#issuecomment-1520200216
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken a lot in `buildLuarocksPackage`?

1. if a `meta` attr isn't passed, it now fails evaluation with `error: attribute 'meta' missing`
2. `passthru` from attrs [is now ignored/overwritten if passed](https://github.com/NixOS/nixpkgs/commit/30a70671f49dbb61abb66a5755398919f81d2d25#diff-55d16b1622e6d8b5d3b387b6553d5141e2639048f6754c1bc6b9fa2f032736f6L210).
3. basically any attrs assigned in the builder now overwrite any passed via `attrs` inputs (including [buildInputs](https://github.com/NixOS/nixpkgs/commit/30a70671f49dbb61abb66a5755398919f81d2d25#diff-55d16b1622e6d8b5d3b387b6553d5141e2639048f6754c1bc6b9fa2f032736f6L119))

I [started trying to fix/revert some of this](https://github.com/NixOS/nixpkgs/compare/master...arcnmx:buildLuaPackage-meta) but I kept discovering more problems and gave up. I think this needs more attention before merging?
