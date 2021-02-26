From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Fri, 26 Feb 2021 10:46:44 +0000
Message-ID: <114290.c786568600@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-786568600
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated why these files wheren't evaluated by ofborg:

* ~~06c403e846dca7c06924a1cf754cfa10b608616f removed the attribute `bspwm-unstable`, but forgot to remove the file. See #114504.~~ Done.
* `magnetophonDSP` is an attrset below top level which doesn't use `recurseIntoAttrs`.
* ~~The OCaml compilers are really old and don't have their own package set anymore. The files are imported/callPackaged nowhere as far as I can tell and can probably be deleted. See #114848.~~ Done.
* `chickenPackages_*` also don't use `recurseIntoAttrs`
* ~~The files in `pkgs/development/interpreters/lua-5` seem to be unused. See #114847.~~ Done.
* The beets plugins are managed inside the `beets` nix expression, so regressions there only are noticed if `beets` is built with the respective plugins enabled.
* `libelf-freebsd` is conditionally imported only of FreeBSD as `libelf` meaning only an evaluator with `stdenv.isFreeBSD == true` would notice the regression. Bigger issue is pure FreeBSD maintenance atm.
* ~~`pkgs/development/libraries/silgraphite/default.nix` doesn't seem to be imported anywhere. See #114849.~~ Done.
* ~~`rebol` was removed in d6cb238c8ec6b129d46d8281713e6f610ad9e45d without replacement. See #114505.~~ Done.
