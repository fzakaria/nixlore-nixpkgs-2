From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Tue, 14 Jun 2022 23:44:50 +0000
Message-ID: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering, is there a specific reason for `-s` and `-w` ldflags not being in the `buildGoModule`'s `buildFlagsArray=()` and shouldn't we enable them by default or, for instance, when the `ldflags` attribute is not explicitly defined by package's derivation?

As outlined in [documentation for `cmd/link`](https://pkg.go.dev/cmd/link), flag description is as follows:
```
-s
	Omit the symbol table and debug information.
-w
	Omit the DWARF symbol table.
```

Right now, if these flags are not included, binaries are left unstripped and consequently bigger in size. Basically, to include these flags would mean to mimic what `strip` command does in `stdenv`. Or we could just add `strip` itself after the build if it's not already somehow inherited from `stdenv`.

CC @NixOS/golang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177698
