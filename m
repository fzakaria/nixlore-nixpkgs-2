From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pulsectl-asyncio: init at 0.2.0
Date: Sat, 30 Oct 2021 21:50:40 +0000
Message-ID: <143906.patch.2d79874974f2@nixpkgs.nixlore.dev>
In-Reply-To: <143906@nixpkgs.nixlore.dev>
References: <143906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143906/commits/2d79874974f29c8ee12fd1f34ccabe740468639c
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulsectl-asyncio/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pulsectl-asyncio/default.nix

diff --git a/pkgs/development/python-modules/pulsectl-asyncio/default.nix b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
new file mode 100644
index 000000000000..ba7548105432
--- /dev/null
+++ b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, pulsectl, pythonOlder }:
+
+buildPythonPackage rec {
+  pname = "pulsectl-asyncio";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qBMIH/HOnt9SXrnrGtZTG4fOb0fftR7mBaU7K4mcYvo=";
+  };
+
+  disabled = pythonOlder "3.6";
+  propagatedBuildInputs = [ pulsectl ];
+  pythonImportsCheck = [ "pulsectl_asyncio" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mhthies/pulsectl-asyncio";
+    description =
+      "A Python 3 asyncio interface on top of the pulsectl library for monitoring and controlling the PulseAudio sound server";
+    license = licenses.mit;
+    maintainers = with maintainers; [ remexre ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 299330a031df..9bd490d025d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5998,6 +5998,8 @@ in {
 
   pulsectl = callPackage ../development/python-modules/pulsectl { };
 
+  pulsectl-asyncio = callPackage ../development/python-modules/pulsectl-asyncio { };
+
   pur = callPackage ../development/python-modules/pur { };
 
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
