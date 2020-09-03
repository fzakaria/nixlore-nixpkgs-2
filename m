From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Show sub options of freeform types
Date: Thu, 03 Sep 2020 19:22:04 +0000
Message-ID: <97042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously if you set the freeform type (as introduced in https://github.com/NixOS/nixpkgs/pull/82743) to e.g. `attrsOf (submodule ..)`, those submodule options wouldn't be shown in the manual.

Originally this problem was brought to my attention by @alexarice

With an option declaration like
```nix
{ lib, ... }: {
  options.foofoofoo = lib.mkOption {
    type = lib.types.submodule {
      freeformType = lib.types.attrsOf (lib.types.submodule {
        options.bar = lib.mkOption {
          description = "Freeform bar";
        };
      });
      options.qux.bar = lib.mkOption {
        description = "Qux bar";
      };
      options.bar = lib.mkOption {
        description = "Submodule bar";
      };
    };
  };
}
```

The manual now correctly shows

![2020-09-03_21-17](https://user-images.githubusercontent.com/20525370/92157813-3f3a2100-ee2b-11ea-9680-41311d8022a7.png)

Ping @roberth 

###### Things done

- [x] Checked that the manual still builds
- [x] Checked that even more complex cases like `freeformType = attrsOf (attrsOf (submodule { freeformType = attrsOf ...` work
- [x] Added a test for checking that submodule options are present

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97042
base-commit: 17d334e05c6a02a5f6aa1ac04332fa28931d64f6
