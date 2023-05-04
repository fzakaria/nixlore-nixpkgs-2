From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] robo: init at 3.0.4
Date: Thu, 04 May 2023 20:51:43 +0000
Message-ID: <229969.patch.a671c0a29587@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/a671c0a295872dc712797c7b660aa7778c0522f0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/robo/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/robo/default.nix

diff --git a/pkgs/development/tools/robo/default.nix b/pkgs/development/tools/robo/default.nix
new file mode 100644
index 000000000000..89a1d278d37b
--- /dev/null
+++ b/pkgs/development/tools/robo/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, php80 }:
+
+php80.buildComposerProject (finalAttrs: {
+  pname = "robo";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "consolidation";
+    repo = "robo";
+    rev = finalAttrs.version;
+    hash = "sha256-d6IxE1pHfNAIaW2jRwl/7bweNFaovV0cTQSF2CwvD1Q=";
+  };
+
+  vendorHash = "sha256-CNmMI1nG9mpX2DxhvHpGJptAbPvJv8Ahd4dI2tpGXmA=";
+
+  meta = with lib; {
+    description = "Modern task runner for PHP";
+    license = licenses.mit;
+    homepage = "https://github.com/consolidation/robo";
+    maintainers = teams.php.members;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97c0c0fb4e6d..6ee4405a7364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11839,6 +11839,8 @@ with pkgs;
 
   rnv = callPackage ../tools/text/xml/rnv { };
 
+  robo = callPackage ../development/tools/robo { };
+
   rosie = callPackage ../tools/text/rosie { };
 
   rounded-mgenplus = callPackage ../data/fonts/rounded-mgenplus { };
