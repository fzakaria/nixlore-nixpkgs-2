From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.wheezy-template: init at 0.1.195
Date: Fri, 25 Sep 2020 15:43:59 +0000
Message-ID: <98767.patch.7c10a10e159b@nixpkgs.nixlore.dev>
In-Reply-To: <98767@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767/commits/7c10a10e159b4f94d216a78627e095f937892f11
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wheezy-template/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/wheezy-template/default.nix

diff --git a/pkgs/development/python-modules/wheezy-template/default.nix b/pkgs/development/python-modules/wheezy-template/default.nix
new file mode 100644
index 000000000000..0b36a307df99
--- /dev/null
+++ b/pkgs/development/python-modules/wheezy-template/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "wheezy.template";
+  version = "0.1.195";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wpdhy58rb0xavbr80nk5xjw75gv0fzwn1anjgpnq30y7lga92pr";
+  };
+
+  meta = {
+    homepage = "https://wheezytemplate.readthedocs.io/en/latest/";
+    description = "A lightweight template library";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53a0fc8797b1..16fb53b57fd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7474,6 +7474,8 @@ in {
 
   wheel = callPackage ../development/python-modules/wheel { };
 
+  wheezy-template = callPackage ../development/python-modules/wheezy-template { };
+
   whichcraft = callPackage ../development/python-modules/whichcraft { };
 
   whisper = callPackage ../development/python-modules/whisper { };
