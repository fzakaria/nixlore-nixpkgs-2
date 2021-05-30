From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: Add an abstraction to fetch Go modules
Date: Sun, 30 May 2021 20:42:54 +0000
Message-ID: <124993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124993
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically the equivalent of #112500 for Go: Compiling non-Go packages that include Go code (possibly in a vendored subproject) that use vendored Go modules that we need to fetch using `go mod vendor`. An example (that prompted me to create this issue) can be seen in #124992.

It would be nice if we had a function like this for Go:
```
cargoDeps = rustPlatform.fetchCargoTarball {
  inherit src;
  sourceRoot = "...";
  name = "${pname}-${version}";
  hash = "...";
};
```

The current code for the fixed-output derivation that fetches vendored Go modules:
https://github.com/NixOS/nixpkgs/blob/b3498236fdb615a6fe30f8f96a88dfcf6f6e1c89/pkgs/development/go-modules/generic/default.nix#L48-L119

I'm not familiar with Go or our Nixpkgs abstractions for it but it seems that if we convert `go-modules` into a function than we should be able to use it outside of `buildGoModule` and use something like this:
```
rm -rf $vendor
cp -r --reflink=auto ${go-modules} $vendor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124993
