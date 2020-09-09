From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google_crc32c: init at v1.0.0
Date: Wed, 09 Sep 2020 11:06:48 +0000
Message-ID: <97529.patch.91ea82f03661@nixpkgs.nixlore.dev>
In-Reply-To: <97529@nixpkgs.nixlore.dev>
References: <97529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97529/commits/91ea82f036619b21a5dbd452a35b97254a9f5fd0
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../python-modules/google_crc32c/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/google_crc32c/default.nix

diff --git a/pkgs/development/python-modules/google_crc32c/default.nix b/pkgs/development/python-modules/google_crc32c/default.nix
new file mode 100644
index 000000000000..ee5dc9dcafe2
--- /dev/null
+++ b/pkgs/development/python-modules/google_crc32c/default.nix
@@ -0,0 +1,24 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "google-crc32c";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1biyzc2sfjb91b19b9axafzn5mr66vy31lbmfralgn7cnrhbjfcl";
+  };
+
+  doCheck = false;  # tests do not ship with pypi package; avoid building from source
+  pythonImportsCheck = [ "google_crc32c" ];
+
+  meta = with stdenv.lib; {
+    description = "Python wrapper of the C library 'Google CRC32C'";
+    homepage = "https://github.com/googleapis/python-crc32c";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ab7000c47166..6f0a7041399d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2455,6 +2455,8 @@ in {
 
   google-compute-engine = callPackage ../tools/virtualization/google-compute-engine { };
 
+  google_crc32c = callPackage ../development/python-modules/google_crc32c { };
+
   google-i18n-address = callPackage ../development/python-modules/google-i18n-address { };
 
   google-music = callPackage ../development/python-modules/google-music { };
