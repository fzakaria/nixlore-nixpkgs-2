From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java properties `format`
Date: Mon, 21 Jun 2021 09:45:45 +0000
Message-ID: <127648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Nixpkgs doesn't have a good implementation of the Java properties standard for writing configs.
It does have some independent, incomplete implementations of it.
We'd be better off having a single writer that implements the format to its full extent, so we don't have to work around the simplistic implementations we do have.

"spec":
https://docs.oracle.com/javase/10/docs/api/java/util/Properties.html#load(java.io.Reader)

`pkgs.formats`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix

The new format, `lib.generators.toProperties` + `pkgs.formats.properties`  follows the java spec. Similar formats do not need to be supported there. Unlike the Java properties, those are probably ad-hoc and better to be based on `lib.generators.toKeyValue`.

Unicode escaping is only relevant for JDK 8.
Whitespace handling and escaping can be improved when needed.
Current ad-hoc properties generators should invoke this new generator.

Why not `lib.generators.toKeyValue`? It does not handle java properties correctly (it's quite specific) and extending it to support java properties correctly would complicate that function disproportionally.

**Metadata**

* homepage URL: https://docs.oracle.com/javase/10/docs/api/java/util/Properties.html#load(java.io.Reader)

* source URL: https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix
* license: nixpkgs
* platforms: nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127648
