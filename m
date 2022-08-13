From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.n2g: init at 0.3.2
Date: Sat, 13 Aug 2022 09:45:32 +0000
Message-ID: <186417.patch.1d1094356884@nixpkgs.nixlore.dev>
In-Reply-To: <186417@nixpkgs.nixlore.dev>
References: <186417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186417/commits/1d1094356884064e7bbc4f254790fa5c02a07716
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/n2g/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/n2g/default.nix

diff --git a/pkgs/development/python-modules/n2g/default.nix b/pkgs/development/python-modules/n2g/default.nix
new file mode 100644
index 000000000000..b36926e0f46b
--- /dev/null
+++ b/pkgs/development/python-modules/n2g/default.nix
@@ -0,0 +1,18 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "n2g";
+  version = "0.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3w182";
+  };
+
+  meta = with lib; {
+    description = "Ed25519 public-key signatures";
+    homepage = "https://github.com/warner/python-ed25519";
+    license = licenses.mit;
+    maintainers = with maintainers; [ np ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53898c7420d6..657107f6a878 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5797,6 +5797,8 @@ in {
 
   myst-parser = callPackage ../development/python-modules/myst-parser { };
 
+  n2g = callPackage ../development/python-modules/n2g { };
+
   nad-receiver = callPackage ../development/python-modules/nad-receiver { };
 
   nagiosplugin = callPackage ../development/python-modules/nagiosplugin { };
