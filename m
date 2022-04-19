From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.brisk-reconciler: init unstable-2020-12-02
Date: Tue, 19 Apr 2022 19:45:11 +0000
Message-ID: <169356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169356
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.brisk-reconciler: init unstable-2020-12-02

```
$ cat ./result/lib/ocaml/4.13.1/site-lib/brisk-reconciler/META 
version = "1.0.0-alpha.0"
description = ""
requires = ""
archive(byte) = "brisk_reconciler.cma"
archive(native) = "brisk_reconciler.cmxa"
plugin(byte) = "brisk_reconciler.cma"
plugin(native) = "brisk_reconciler.cmxs"
package "ppx" (
  directory = "ppx"
  version = "1.0.0-alpha.0"
  description = ""
  requires(ppx_driver) = "ppxlib ppxlib.ast"
  archive(ppx_driver,byte) = "brisk_ppx.cma"
  archive(ppx_driver,native) = "brisk_ppx.cmxa"
  plugin(ppx_driver,byte) = "brisk_ppx.cma"
  plugin(ppx_driver,native) = "brisk_ppx.cmxs"
  # This line makes things transparent for people mixing preprocessors
  # and normal dependencies
  requires(-ppx_driver) = ""
  ppx(-ppx_driver,-custom_ppx) = "./ppx.exe --as-ppx"
  library_kind = "ppx_rewriter"
```

I always struggle to properly define the `propagatedBuildInputs`. As there is:
`requires(ppx_driver) = "ppxlib ppxlib.ast"`
Should `ppxlib` be propagated?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169356
base-commit: 59f5ec632d141dea249aa767a759496bf5a905c8
