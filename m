From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nimPackages.gintro: init at 0.8.0
Date: Thu, 12 Oct 2023 11:04:33 +0000
Message-ID: <260664.patch.f8c39ef4e2a1@nixpkgs.nixlore.dev>
In-Reply-To: <260664@nixpkgs.nixlore.dev>
References: <260664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260664/commits/f8c39ef4e2a125e5fdd4ede325d55ab1f971870f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/gintro/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/nim-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/nim-packages/gintro/default.nix

diff --git a/pkgs/development/nim-packages/gintro/default.nix b/pkgs/development/nim-packages/gintro/default.nix
new file mode 100644
index 000000000000..2abf5bbf2cbe
--- /dev/null
+++ b/pkgs/development/nim-packages/gintro/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, nimPackages
+, fetchFromGitHub
+}:
+
+nimPackages.buildNimPackage rec {
+  pname = "gintro";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ParrotSec";
+    repo = "gintro";
+    rev = version;
+    hash = "sha256-RueZtSoZDWzveytD77bV9ZDsVyIAseF4CIuKq4IYeOQ=";
+  };
+
+  meta = {
+    description = "Nim library for gtk";
+    homepage = "https://github.com/ParrotSec/gintro";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 8c1375935ea6..1c61c33a3386 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -50,6 +50,8 @@ lib.makeScope newScope (self:
     getdns = callPackage ../development/nim-packages/getdns {
       inherit (pkgs) getdns; };
 
+    gintro = callPackage ../development/nim-packages/gintro { };
+
     hashlib = callPackage ../development/nim-packages/hashlib { };
 
     hts = callPackage ../development/nim-packages/hts { };
