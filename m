From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Thu, 10 Dec 2020 19:40:46 +0000
Message-ID: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The closure of the iso-minimal derivation contains a version of the 'isl' library that does not build deterministically.

**To Reproduce**

The 'normal' isl library is reproducible: `nix-build '<nixpkgs>' -A isl --check` succeeds.

However, an isl that is a transitive dependency of busybox-sandbox-shell is not reproducible:

    nix-build $(nix-store --query --graph `nix-instantiate '<nixpkgs>' -A busybox-sandbox-shell` | grep -e "isl-0.20.* -> " | grep musl | cut -d "\"" -f 2 | uniq) --check

I'm not sure how to diagnose what's different with this isl derivation that makes it unreproducible. I also tried `nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.musl64' -A isl --check`, but that also succeeds for me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106587
