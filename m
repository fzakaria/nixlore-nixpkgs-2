From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdom: init at 0.9.3
Date: Fri, 26 May 2023 07:35:11 +0000
Message-ID: <234163.patch.ff695bc8cca5@nixpkgs.nixlore.dev>
In-Reply-To: <234163@nixpkgs.nixlore.dev>
References: <234163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234163/commits/ff695bc8cca589f4133bd70fcd3e5993962989f1
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tdom/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/libraries/tdom/default.nix

diff --git a/pkgs/development/libraries/tdom/default.nix b/pkgs/development/libraries/tdom/default.nix
new file mode 100644
index 000000000000..92934f1b6a72
--- /dev/null
+++ b/pkgs/development/libraries/tdom/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchfossil, tcl }:
+
+tcl.mkTclDerivation {
+  pname = "tdom";
+  version = "0.9.3";
+
+  src = fetchfossil {
+    url = "http://tdom.org";
+    rev = "3eb60c75dad1df56";
+    sha256 = "sha256-3Odqzlo9wEpbSQceHNaeceb6OSWtueSxyWxmfc7T1AY=";
+  };
+
+  meta = with lib; {
+    homepage = "https://tdom.org/";
+    description = "An XML / DOM / XPath / XSLT / HTML / JSON implementation for Tcl";
+    license = licenses.mpl20;
+    platforms = tcl.meta.platforms;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6bf4993f8a4..eaf6155fedd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24186,6 +24186,8 @@ with pkgs;
 
   tdlib = callPackage ../development/libraries/tdlib { };
 
+  tdom = callPackage ../development/libraries/tdom { };
+
   tecla = callPackage ../development/libraries/tecla { };
 
   tectonic = callPackage ../tools/typesetting/tectonic {
