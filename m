From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 03 Nov 2022 15:26:27 +0000
Message-ID: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/195562, see discussion there.

A nice side effect is that we can leverage `toPretty`'s `allowPrettyValues` feature to make scrubbed derivations pretty-print as `pkgs.foo`. This should allow us to *mostly* get rid of the

```
default = pkgs.foo;
defaultText = lib.literalExpression "pkgs.foo";
```

pattern which is so easy to get wrong (though instances like `cfg.package` would still require it).

Note that if this approach works out, we can maybe turn it into a *promise* that `optionAttrSetToDocList` does not output non-rendered Nix values, so that we can eventually get rid of all the other Nix rendering code, in-tree and out-of-tree.

Regarding the first commit, I am aware that most of these issues would be avoided by adding proper type checks to defaults and examples. I'll try to look into this next.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199363
base-commit: 299a800c4c1c0c56c54c81bb7ce575af5958437f
