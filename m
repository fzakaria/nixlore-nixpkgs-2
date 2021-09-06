From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Mon, 06 Sep 2021 20:41:49 +0000
Message-ID: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nar`, as I understand it, was designed as a deterministic alternative to `tar`.
Although it is good for packing/unpacking Nix Store items deep inside utilities such as `nix-copy-closure` or `nix-build` when interacting with substitutes, there is a need for such a general purpose archiver for creating deterministic source tarballs, even within existing nixpkgs codebase (see example below).

Creating a `.nar` archive using a normal (not Nix Store) directory as input is not easy, but still possible.

But `stdenv` in nixpkgs cannot decompress native `.nar` tarballs, only `.tar`, so people keep inventing "deterministic tar" to feed `stdenv` with them, as if the problem of deterministic tarballs had not been solved in the Nix ecosystem from the beginning.

https://github.com/NixOS/nixpkgs/blob/bcddcb26be51f9aecb21f53b163f9d9a7c03731f/pkgs/development/libraries/qt-5/5.15/default.nix#L69-L80

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136931
