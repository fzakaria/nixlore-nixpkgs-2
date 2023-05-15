From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/46] acstore: init at 20230226
Date: Mon, 15 May 2023 13:30:56 +0000
Message-ID: <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/9380a7f84dcdf256bc9941fdccdf6103e65346f0
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acstore/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/acstore/default.nix

diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
new file mode 100644
index 000000000000..fda4fe2687bf
--- /dev/null
+++ b/pkgs/development/python-modules/acstore/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "acstore";
+
+  version = "20230226";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-MDeWOU1cv6dW8LL2UmdUbSwm0vg4YfxvpTDTb15+/+s=";
+  };
+
+  meta = with lib; {
+    description = "ACStore, or Attribute Container Storage, provides a stand-alone implementation to read and write attribute container storage files";
+    downloadPage = "https://github.com/log2timeline/acstore/releases";
+    homepage = "https://github.com/log2timeline/acstore";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6585c109103..a206aa5323cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -38,6 +38,8 @@ self: super: with self; {
 
   acquire = callPackage ../development/python-modules/acquire { };
 
+  acstore = callPackage ../development/python-modules/acstore { };
+
   actdiag = callPackage ../development/python-modules/actdiag { };
 
   adafruit-io = callPackage ../development/python-modules/adafruit-io { };
