From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs Manual does not build
Date: Fri, 04 Dec 2020 22:57:01 +0000
Message-ID: <105925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105925
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The nixpkgs manual does not build when using nix flake.

**To Reproduce**
1. Check out nixpkgs
2. Enable flake support with nix
3. Run `nix build .#htmlDocs.nixpkgsManual

**Expected behavior**
Have the html documentation of nixpkgs built

**Additional context**
Tried on master @ 40440b2209ed82520194ca40010b7cb3a65e233a
```
error: --- Error -------------------------------------------------------------- nix
builder for '/nix/store/alqihkpj2mbxycjps2dkbn9696pj265k-nixpkgs-manual.drv' failed with exit code 2; last 10 log lines:
  warning: failed to load external entity "functions/library/generated/overrides/lib.options.scrubOptionValue.xml"
  warning: failed to load external entity "functions/library/generated/overrides/lib.options.literalExample.xml"
  warning: failed to load external entity "functions/library/generated/overrides/lib.options.showOption.xml"
  builders/packages/firefox.section.xml:60: parser error : Extra content at the end of the document
  <section xml:id="troubleshooting">
  ^
  builders/packages/index.xml:13: element include: XInclude error : could not load builders/packages/firefox.section.xml, and no fallback was found
  jing doc-support/result/docbook.rng manual-full.xml
  /build/doc/manual-full.xml:22034:42: error: element "xi:include" not allowed here; expected the element end-tag or element "bibliography", "glossary", "index", "section", "simplesect" or "toc"
  make: *** [Makefile:29: validate] Error 1
```
**Notify maintainers**
Since the error seems to be related to the newly added firefox documentation I am cc-ing @Luis-Hebendanz

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105925
