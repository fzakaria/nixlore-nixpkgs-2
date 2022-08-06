From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] haskellPackages: temporarily test entire package set on Hydra
Date: Sat, 06 Aug 2022 12:07:48 +0000
Message-ID: <185409.patch.1fafd4b37c3a@nixpkgs.nixlore.dev>
In-Reply-To: <185409@nixpkgs.nixlore.dev>
References: <185409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185409/commits/1fafd4b37c3a251549c54940c587122020307630
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty list of broken and transitive broken packages to make Hydra build
all of them. After Hydra is finished, we'll be able to repopulate these
lists with mark-broken.sh and reveal some stale broken flags in the
process, hopefully.
---
 .../configuration-hackage2nix/broken.yaml     |  5904 ------
 .../transitive-broken.yaml                    |  4234 ----
 .../haskell-modules/hackage-packages.nix      | 16012 ----------------
 3 files changed, 26150 deletions(-)

[nixlore: this patch is 3000909 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1fafd4b37c3a251549c54940c587122020307630.patch
