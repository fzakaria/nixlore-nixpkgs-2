From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.phonemes2ids: init at 1.2.2
Date: Mon, 23 May 2022 14:41:31 +0000
Message-ID: <174131.patch.e997ace88ac3@nixpkgs.nixlore.dev>
In-Reply-To: <174131@nixpkgs.nixlore.dev>
References: <174131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174131/commits/e997ace88ac312c19e7785ff50087f0d1fec3b04
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/phonemes2ids/default.nix   | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/phonemes2ids/default.nix

diff --git a/pkgs/development/python-modules/phonemes2ids/default.nix b/pkgs/development/python-modules/phonemes2ids/default.nix
new file mode 100644
index 000000000000..a39142e848b8
--- /dev/null
+++ b/pkgs/development/python-modules/phonemes2ids/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "phonemes2ids";
+  version = "1.2.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8e3e9e0723215c7187b56276bb053688a43851d8deb9948432e793262551c2ac";
+  };
+
+  meta = with lib; {
+    description = "Convert phonemes to integer ids";
+    homepage = https://github.com/rhasspy/phonemes2ids;
+    license = licenses.mit;
+    maintainers = [ maintainers.tilcreator ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7262b18c944b..b5868329de8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6338,6 +6338,8 @@ in {
 
   pencompy = callPackage ../development/python-modules/pencompy { };
 
+  phonemes2ids = callPackage ../development/python-modules/phonemes2ids { };
+
   pixcat = callPackage ../development/python-modules/pixcat { };
 
   pyprecice = callPackage ../development/python-modules/pyprecice { };
