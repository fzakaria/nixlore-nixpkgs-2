From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glirc: unbreak
Date: Tue, 31 May 2022 08:17:51 +0000
Message-ID: <175579.patch.3036f9380476@nixpkgs.nixlore.dev>
In-Reply-To: <175579@nixpkgs.nixlore.dev>
References: <175579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175579/commits/3036f93804761d50ccdd66a03a1289fe73d09ef8
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 +++++++++++++-
 .../configuration-hackage2nix/broken.yaml          |  1 -
 .../haskell-modules/hackage-packages.nix           |  2 --
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cc20e35b753c..a0230913764f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2550,7 +2550,19 @@ self: super: {
 
   # attoparsec bump is on v2 branch, but not released yet
   irc-core = assert super.irc-core.version == "2.10"; doJailbreak super.irc-core;
-  glirc = assert super.irc-core.version == "2.10"; doJailbreak super.glirc;
+  glirc = assert super.irc-core.version == "2.10"; (super.glirc.override {
+    # glirc 2.39 depends on a future release of irc-core
+    irc-core = super.irc-core.overrideAttrs (_: {
+      src = pkgs.fetchFromGitHub {
+        owner = "glguy";
+        repo = "irc-core";
+        rev = "v2.39";
+        sha256 = "sha256-3a47Ivy7QPzx6FjxO+lGHojHqTf0aDwrpl5khLyfeYE=";
+      };
+      sourceRoot = "source/lib";
+    });
+    vty = super.vty_5_35_1;
+  });
   hookup = assert super.irc-core.version == "2.10"; doJailbreak super.hookup;
 
   # 2022-02-25: Unmaintained and to strict upper bounds
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2ecf14912009..12155d9e11da 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1745,7 +1745,6 @@ broken-packages:
   - gli
   - glicko
   - glider-nlp
-  - glirc
   - GLMatrix
   - global-variables
   - glob-posix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cfccf3c8a4e4..a7e1ce4669ea 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -110949,9 +110949,7 @@ self: {
        testHaskellDepends = [ base HUnit ];
        description = "Console IRC client";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
        maintainers = with lib.maintainers; [ kiwi ];
-       broken = true;
      }) {};
 
   "gll" = callPackage
