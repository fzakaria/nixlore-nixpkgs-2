From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.pysqueezebox: init at 0.4.0
Date: Sun, 30 Aug 2020 18:58:59 +0000
Message-ID: <96689.patch.d5ba5db950a9@nixpkgs.nixlore.dev>
In-Reply-To: <96689@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689/commits/d5ba5db950a9c161928019dbf41903a632a4494e
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysqueezebox/default.nix   | 20 +++++++++++++++++++
 .../home-assistant/component-packages.nix     |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pysqueezebox/default.nix

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
new file mode 100644
index 000000000000..5267da9fc5b5
--- /dev/null
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "pysqueezebox";
+  version = "0.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "02d73e98314a63a38c314d40942a0b098fb59d2f08ac39b2627cfa73f785cf0d";
+  };
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Asynchronous library to control Logitech Media Server";
+    homepage = "https://github.com/rajlaud/pysqueezebox";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nyanloutre ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4a6989989aeb..4e50373b2c96 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -755,7 +755,7 @@
     "spotcrime" = ps: with ps; [ ]; # missing inputs: spotcrime
     "spotify" = ps: with ps; [ aiohttp-cors spotipy ];
     "sql" = ps: with ps; [ sqlalchemy ];
-    "squeezebox" = ps: with ps; [ ]; # missing inputs: pysqueezebox
+    "squeezebox" = ps: with ps; [ pysqueezebox ];
     "ssdp" = ps: with ps; [ aiohttp-cors defusedxml netdisco zeroconf ];
     "starline" = ps: with ps; [ ]; # missing inputs: starline
     "starlingbank" = ps: with ps; [ ]; # missing inputs: starlingbank
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b23bdd75db15..f063626b8455 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5708,6 +5708,8 @@ in {
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
+  pysqueezebox = callPackage ../development/python-modules/pysqueezebox { };
+
   PyStemmer = callPackage ../development/python-modules/pystemmer {};
 
   # Missing expression?
