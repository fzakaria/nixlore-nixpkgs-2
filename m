From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Mon, 03 May 2021 19:16:22 +0000
Message-ID: <121613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allows coercing lists to values. E.g.

```nix
let
  pkgs = import ./. {};
  format = pkgs.formats.ini {
    listToValue = pkgs.lib.concatMapStringsSep ", " (pkgs.lib.generators.mkValueStringDefault {});
  };
in format.generate "config.ini" {
  foo.bar = [ 10 true ];
}
```

to create
```ini
[foo]
bar=10, true
```

For https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619571093

Ping @aanderse @dotlambda @andir 

###### Things done

- [x] Tested manually
- [x] Added new test, running all format tests successfully with `nix-build pkgs/pkgs-lib/tests`
- [x] Updated docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121613
base-commit: 37e2fbda397880a38af91dbf266b19cd3955ed07
