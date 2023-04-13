From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Thu, 13 Apr 2023 19:30:16 +0000
Message-ID: <226061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `doc` expressions take both a `pkgs` packageset as well as a `nixpkgs` argument whose purpose is unclear.

I traced all the usage of `nixpkgs` and it appears to be simply "any attrset with a `revision` attribute".  Let's replace this argument with `nixpkgs-revision` so people know what its purpose is.

I did not change the arguments to `doc/default.nix` because it might
be considered an exposed public interface (does Hydra
`nix-instantiate` it directly?).  We should give it an entry in
all-packages.nix and access it that way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226061
base-commit: f53d20ef81e9d98033ccf34509aace3e99dcfbb7
