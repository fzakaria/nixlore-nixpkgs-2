From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whispers: migrate wrapper to by-name and fix semgrep
Date: Sun, 13 Dec 2026 14:45:38 +0000
Message-ID: <601882.patch.86d6cf4536b9@nixpkgs.nixlore.dev>
In-Reply-To: <601882@nixpkgs.nixlore.dev>
References: <601882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601882/commits/86d6cf4536b9dab6d648385763c3c702e40c4669
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whispers/package.nix                | 5 +++++
 pkgs/development/python-modules/semgrep/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                     | 2 --
 3 files changed, 7 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/wh/whispers/package.nix

diff --git a/pkgs/by-name/wh/whispers/package.nix b/pkgs/by-name/wh/whispers/package.nix
new file mode 100644
index 000000000000..538eaf9c8c58
--- /dev/null
+++ b/pkgs/by-name/wh/whispers/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.whispers
diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index bcfcc2fc761c..e849480954e3 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -20,7 +20,7 @@
   exceptiongroup,
   glom,
   jsonschema,
-  mcp,
+  mcp_1,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
   opentelemetry-instrumentation-requests,
@@ -55,6 +55,7 @@
 
 let
   common = import ./common.nix { inherit lib; };
+  mcp = mcp_1;
 in
 buildPythonPackage (finalAttrs: {
   pname = "semgrep";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4b7313dd98..8d9547b7a3a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8588,8 +8588,6 @@ with pkgs;
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
 
-  whispers = with python3Packages; toPythonApplication whispers;
-
   # Should always be the version with the most features
   w3m-full = w3m;
 
