From: "Evax Software" <contact@evax.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcsfs: init at 0.7.1
Date: Mon, 02 Nov 2020 11:34:29 +0000
Message-ID: <102473.patch.04b394a20c29@nixpkgs.nixlore.dev>
In-Reply-To: <102473@nixpkgs.nixlore.dev>
References: <102473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102473/commits/04b394a20c29f9765d2dd78f0ed4a4b46e8a720a
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcsfs/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/gcsfs/default.nix

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
new file mode 100644
index 000000000000..af6acf68a0f1
--- /dev/null
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, fsspec
+, google_auth
+, google-auth-oauthlib
+, requests
+, decorator
+, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "gcsfs";
+  version = "0.7.1";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03658dfbf1a734d987aab3631e0a342b3d7e24a24998b4d8d2491fdd21053720";
+  };
+
+  # tests are accessing the network
+  doCheck = false;
+  pythonImportsCheck = [ "gcsfs" ];
+
+  propagatedBuildInputs = [
+    fsspec
+    google_auth
+    google-auth-oauthlib
+    requests
+    decorator
+    aiohttp
+  ];
+
+  meta = with lib; {
+    description = "Pythonic file-system for Google Cloud Storage";
+    homepage = "https://github.com/dask/gcsfs";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ evax ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30802297181a..be87a0b26372 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2472,6 +2472,8 @@ in {
 
   gcovr = callPackage ../development/python-modules/gcovr { };
 
+  gcsfs = callPackage ../development/python-modules/gcsfs { };
+
   gdal = toPythonModule (pkgs.gdal.override { pythonPackages = self; });
 
   gdata = callPackage ../development/python-modules/gdata { };
