From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strictDeps breaks libs in checkInputs
Date: Wed, 23 Feb 2022 20:06:08 +0000
Message-ID: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
checkInputs are added to nativeBuildInputs but not buildInputs when doCheck is set, so libs added to checkInputs cannot be found by compilers when strictDeps is true.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L150-L151

### Steps To Reproduce
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "whatever";
  checkInputs = [ zlib ];
  nativeBuildInputs = [ pkg-config ];
  doCheck = true;
  strictDeps = true;
  buildCommand = ''
    pkg-config --cflags zlib
    touch $out
  '';
}

```
When strictDeps is set, pkg-config fails to find zlib, whereas it finds it without strictDeps.

Note: needing libs in checkInputs is very common in ocamlPackages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161570
