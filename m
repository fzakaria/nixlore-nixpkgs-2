From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] lib.path.difference: init
Date: Fri, 06 Jan 2023 20:50:04 +0000
Message-ID: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Calculates the difference between a set of paths, meaning the common ancestor and the individual subpaths of them. Example:

```nix
path.difference { x = /a/b/c/d; y = /a/b/u/v; }

-> { commonPrefix = /a/b; suffix = { x = "./c/d"; y = "./u/v"; }; }
```

Notably this implementation doesn't rely on calling `toString` on paths, which makes the implementation rather tricky. This implementation also ensures that the given paths have a matching filesystem root, otherwise it throws an error. The [lazy trees PR](https://github.com/NixOS/nix/pull/6530) is the only known case where this could happen:

```nix
let
  lazyPath = (fetchTree { url = ./.; type = "git"; }).outPath;
in (import ./. {}).lib.path.difference {
  x = ./.;
  y = lazyPath;
}
```

```
error: lib.path.difference: Path x = /home/tweagysil/antithesis/nixpkgs (root /) has a different filesystem
  root than path y = /home/tweagysil/antithesis/nixpkgs/ (root /home/tweagysil/antithesis/nixpkgs/
```

Originally implemented in #200718. Relates to other work in [the path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles: 

###### Things done

- [ ] Documentation
- [ ] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209375
base-commit: c1de216863330045c4fb5e51a957ad0d8fe812ea
