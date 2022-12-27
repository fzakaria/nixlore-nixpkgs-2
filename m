From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `either` does not propagate suboptions
Date: Tue, 27 Dec 2022 12:48:43 +0000
Message-ID: <207962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207962
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An option with the type `either foo (submodule ...)` (or `oneOf [ (submodule ...) ... ]`) will not have the suboptions of the submodule appear in the manual. This popped up in https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1007271531.

The obvious fix would be to add something like `getSubOptions = prefix: lib.attrsets.unionOfDisjoint (t1.getSubOptions prefix) (t2.getSubOptions prefix);` to `either`, but this results in an infinite recursion because of recursively defined types like `(pkgs.formats.yaml {}).type`:

https://github.com/NixOS/nixpkgs/blob/946eafda3cf1fc6b56efe5fd456ddd3828855ddb/pkgs/pkgs-lib/formats.nix#L73-L85

Generating the documentation for an option `foo` of that type will try to get the suboptions for `foo`, which will recurse to get the suboptions for `foo.<name>`, then `foo.<name>.<name>`, etc.

We could hack our way around this by overriding `getSubOptions` manually for recursive types, or setting a maximum recursion depth, but I can't really think of an elegant solution to this. Maybe we should just live with it, and document that `submodule` in `either` is not supported.

cc @infinisil @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207962
