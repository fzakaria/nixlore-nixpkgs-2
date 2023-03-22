From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: better error for invalid option declarations
Date: Wed, 22 Mar 2023 10:29:55 +0000
Message-ID: <222516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222516
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make `byName` aware of whether it's processing options or config to give slightly more accurate error messages.

This presumably would have been useful in https://github.com/nix-community/home-manager/pull/3793#discussion_r1144453529, cc @DamienCassou

```nix
with import ./lib;
(evalModules {
  modules = [ {
    options = {
      imports = [ {} ];
    };
  } ];
}).config
```

```
error: An option declaration for `imports' has type
       `list' rather than an attribute set.
       Did you mean to define this outside of `options'?
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222516
base-commit: 5bf9765c0a304850242b9cf5998818e0a9548903
