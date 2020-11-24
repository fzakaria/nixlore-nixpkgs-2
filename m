From: "Robert Djubek" <envy1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages.matterhorn: unbreak
Date: Tue, 24 Nov 2020 13:58:43 +0000
Message-ID: <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
In-Reply-To: <104770@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770/commits/a3ccd726ecf087ac8db01ced4bd6ebe53d447db3
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskellPackages.mattermost-api: unbreak
haskellPackages.mattermost-api-qc: unbreak
---
 pkgs/development/haskell-modules/configuration-common.nix   | 3 ++-
 .../haskell-modules/configuration-hackage2nix.yaml          | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 885ea2dde701..44af72af1cf7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -338,7 +338,8 @@ self: super: {
     then dontCheck super.math-functions # "erf table" test fails on Darwin https://github.com/bos/math-functions/issues/63
     else super.math-functions;
   matplotlib = dontCheck super.matplotlib;
-
+  # https://github.com/matterhorn-chat/matterhorn/issues/679 they do not want to be on stackage
+  matterhorn = doJailbreak super.matterhorn; # this is needed until the end of time :')
   memcache = dontCheck super.memcache;
   metrics = dontCheck super.metrics;
   milena = dontCheck super.milena;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 479dfb1374d7..b34826bf309b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2698,6 +2698,9 @@ package-maintainers:
     - config-value
     - glirc
     - irc-core
+    - matterhorn
+    - mattermost-api
+    - mattermost-api-qc
     - QuickCheck_2_14_2
     - random_1_2_0
     - Unique
@@ -7739,9 +7742,6 @@ broken-packages:
   - matrix-market
   - matrix-sized
   - matsuri
-  - matterhorn
-  - mattermost-api
-  - mattermost-api-qc
   - maude
   - maxent
   - maxent-learner-hw
