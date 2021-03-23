From: "seghers" <seghers@captje.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.incapsula-cracker-py3: init at 0.1.8.1
Date: Tue, 23 Mar 2021 22:43:08 +0000
Message-ID: <117412.patch.f718565778b5@nixpkgs.nixlore.dev>
In-Reply-To: <117412@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412/commits/f718565778b509b171de9e4e74879cf657cd04de
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../incapsula-cracker-py3/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/incapsula-cracker-py3/default.nix

diff --git a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
new file mode 100644
index 000000000000..011c9e0e79f1
--- /dev/null
+++ b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, beautifulsoup4, requests, six }:
+
+buildPythonPackage rec {
+  pname = "incapsula-cracker-py3";
+  version = "0.1.8.1";
+
+  src = fetchPypi {
+      inherit pname version;
+      sha256 = "60079f6602a3e4ef21d68e7bc99b52e378ae1d0e55135b05de01a241d71d1fe7";
+  };
+
+  propagatedBuildInputs = [ beautifulsoup4 requests six ];
+
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "bs4" "beautifulsoup4"
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Bypass sites guarded with Incapsula";
+    homepage = "https://github.com/ziplokk1/incapsula-cracker-py3";
+    license = licenses.unlicense;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b35c242edb3..c52648b2c6f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3277,6 +3277,8 @@ in {
 
   imutils = callPackage ../development/python-modules/imutils { };
 
+  incapsula-cracker-py3 = callPackage ../development/python-modules/incapsula-cracker-py3 { };
+
   incomfort-client = callPackage ../development/python-modules/incomfort-client { };
 
   incremental = callPackage ../development/python-modules/incremental { };
