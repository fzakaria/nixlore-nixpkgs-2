From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/47] maintainers/scripts/haskell/*transitive-broken*: Fix an error message
Date: Sat, 29 Apr 2023 18:49:30 +0000
Message-ID: <228965.patch.ef41eed24f0c@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965/commits/ef41eed24f0c2b03f6dc435d9bfe53c279fbf68b
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/haskell/regenerate-transitive-broken-packages.sh   | 2 +-
 .../configuration-hackage2nix/transitive-broken.yaml           | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
index df9e6918ac56..a317dba4d4e7 100755
--- a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
@@ -8,7 +8,7 @@ readonly TMP_TEMPLATE
 
 tmpfile=$(mktemp "$TMP_TEMPLATE")
 
-trap 'rm "${tmpfile}"' 0
+trap 'rm -f "${tmpfile}"' 0
 
 config_file=pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index fd166bf7fd32..896d783ff6a7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1270,7 +1270,6 @@ dont-distribute-packages:
  - distribution-plot
  - dixi
  - dl-fedora
- - dl-fedora_0_9_5
  - dmenu-pkill
  - dmenu-pmount
  - dmenu-search
@@ -1284,6 +1283,7 @@ dont-distribute-packages:
  - doc-review
  - domain
  - domain-aeson
+ - domain-aeson_0_1_1_1
  - domain-cereal
  - domaindriven
  - dormouse-client
@@ -3247,7 +3247,6 @@ dont-distribute-packages:
  - quickcheck-relaxng
  - quickcheck-state-machine
  - quickcheck-state-machine-distributed
- - quickcheck-state-machine_0_7_2
  - quicktest
  - quipper
  - quipper-algorithms
