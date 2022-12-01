From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: passdown additional rendereds for key-value generators
Date: Thu, 01 Dec 2022 21:19:42 +0000
Message-ID: <203999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203999
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new renderers that users can set:
- `mkValueStringList`
- `mkValueStringAttrset`
- `mkValueStringFunction`

This enables us to render a `nix.conf` from `self.nixConfig` cleanly:

```nix
lib: lib.generators.toKeyValue {
  mkKeyValue = lib.generators.mkKeyValueDefault {
    mkValueString = v: lib.generators.mkValueStringDefault {
      mkValueStringList = lib.concatStringsSep " " v;
    } v;
  } " = ";
}
```


(e.g. in a shell hook via `NIX_CONFIG` c/o legacy/stable nix tooling)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203999
base-commit: dd7052343387e889778cac530065567fa9735e2a
