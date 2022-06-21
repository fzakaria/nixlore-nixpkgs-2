From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable `config.strictDepsByDefault = true` by default
Date: Tue, 21 Jun 2022 17:40:15 +0000
Message-ID: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps` helps keeping cleaner `PATH`s for cross-compiled packages. But it's also useful to have for native builds: it helps writing nix derivations that have better chance of working when cross-compiled later.

A bunch of packages will need to sort out their `buildInputs / nativeBuildInputs` depends. Or more precise `depsBuildBuild & co.` finer grained equivalents.

https://github.com/NixOS/nixpkgs/blob/913ee4f295c6a0cc801effd3c72906639a31fdb0/pkgs/stdenv/generic/make-derivation.nix#L345-L346

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178468
