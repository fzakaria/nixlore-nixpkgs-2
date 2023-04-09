From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] robo: init at 4.0.4
Date: Sun, 09 Apr 2023 09:56:18 +0000
Message-ID: <225401.patch.9d082059be0a@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/9d082059be0a46838b5d5fc1ba5efecee3ada61c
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
index 000000000000..a36ad392bb4b
--- /dev/null
+++ b/pkgs/development/tools/robo/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, php }:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "robo";
+  version = "4.0.4";
+
+  src = fetchFromGitHub {
+    owner = "consolidation";
+    repo = "robo";
+    rev = finalAttrs.version;
+    hash = "sha256-4sQc3ec34F5eBy9hquTqmzUgvFCTlml3LJdP39gPim4=";
+  };
+
+  vendorHash = "sha256-cbXpluxBGSFatDmoblL57UMG1+g7SrmEXVMA4iaYfkY=";
+
+  meta = with lib; {
+    description = "Modern task runner for PHP";
+    license = licenses.mit;
+    homepage = "https://github.com/consolidation/robo";
+    maintainers = teams.php.members;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de2207421c53..d13e4d69d13f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12544,6 +12544,8 @@ with pkgs;
 
   roam-research = callPackage ../applications/office/roam-research { };
 
+  robo = callPackage ../development/tools/robo { };
+
   rosie = callPackage ../tools/text/rosie { };
 
   rounded-mgenplus = callPackage ../data/fonts/rounded-mgenplus { };
