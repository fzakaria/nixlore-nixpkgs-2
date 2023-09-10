From: "god464" <god464@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] test
Date: Sun, 10 Sep 2023 10:10:55 +0000
Message-ID: <254367.patch.87d787c2280b@nixpkgs.nixlore.dev>
In-Reply-To: <254367@nixpkgs.nixlore.dev>
References: <254367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254367/commits/87d787c2280bfae8ca8434c2b4a37331ec940178
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/standard/default.nix | 24 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/standard/default.nix

diff --git a/pkgs/development/tools/standard/default.nix b/pkgs/development/tools/standard/default.nix
new file mode 100644
index 000000000000..a20baecc0179
--- /dev/null
+++ b/pkgs/development/tools/standard/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "standard";
+  version = "17.1.0";
+
+  src = fetchFromGitHub {
+    owner = "standard";
+    repo = "standard";
+    rev = "v${version}";
+    hash = "sha256-paLvnwXOeTC4SSc+j/LhMLd4j8FgRa1QzGg6bxtlvTs=";
+  };
+
+  npmDepsHash = "sha256-qYP82/A4Dledo7vCMDgJ6VbZTa4d4qzAM31tBrsC2o4=";
+
+  meta = with lib; {
+    description = "JavaScript Style Guide, with linter & automatic code fixer";
+    homepage = "https://github.com/standard/standard";
+    changelog =
+      "https://github.com/standard/standard/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 887e05b63691..e188563b5e0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25341,6 +25341,8 @@ with pkgs;
 
   sqlcipher = callPackage ../development/libraries/sqlcipher { };
 
+  standard = callPackage ../development/tools/standard { };
+
   standardnotes = callPackage ../applications/editors/standardnotes { };
 
   stfl = callPackage ../development/libraries/stfl { };
