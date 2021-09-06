From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 06 Sep 2021 15:39:55 +0000
Message-ID: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got tired of seeing broken defaults and examples in the manual, so I did a bit of cleaning up. The main changes are:

- ~`defaultText`: moved `literalExample` from declarations to `lib/options.nix` since it doesn't make sense to have a non-literal `defaultText`~
- ~made `literalExample` idempotent to avoid breakage if people still use `literalExample` in `defaultText`~
- added a few missing `literalExample`s in literal examples
- added `defaultText` for some options whose default value uses interpolation or functions
- added quotes around some literal examples and defaults to make them valid Nix values. For example, `"\${pkgs.hello}/bin/hello"` becomes `''"''${pkgs.hello}/bin/hello"''`

This is by no means exhaustive or systematic, just hopefully a step in the right direction.

In some cases, adding a `defaultText` leads to quite a lot of code duplication. I recognise that this is less than ideal, but it's better than having a broken manual in my opinion. Perhaps a better future solution for these cases would be to add a way for the default field in the manual to simply link to the default field in the source code.

I also added a tiny bit of documentation about `defaultText` and `literalExample` in the NixOS manual.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136909
base-commit: 03754a32a00fcf325e3735240bcd28d4b6e44abc
