From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.spinners: init at 0.0.24
Date: Sat, 14 Nov 2020 21:10:09 +0000
Message-ID: <103841.patch.8750b7f1bcc2@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/8750b7f1bcc2f1ccaafcf721ec1808fec13ef4c0
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c50f779a6302d18b7f7d7cee5593e3643840156)
---
 .../python-modules/spinners/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/spinners/default.nix

diff --git a/pkgs/development/python-modules/spinners/default.nix b/pkgs/development/python-modules/spinners/default.nix
new file mode 100644
index 000000000000..62cbb969fd2c
--- /dev/null
+++ b/pkgs/development/python-modules/spinners/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchPypi, buildPythonPackage, termcolor, six
+, log-symbols }:
+
+buildPythonPackage rec {
+  pname = "spinners";
+  version = "0.0.24";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "HrautHgdcqtC7YoB3PIPMAK/UHQNcVTRL7jJdpv54n8=";
+  };
+
+  propagatedBuildInputs = [ termcolor six log-symbols ];
+
+  # tries to use /homeless-shelter to mimic container usage, etc
+  doCheck = false;
+
+  pythonImportsCheck = [ "spinners" ];
+
+  meta = with lib; {
+    description = "More than 60 spinners for terminal";
+    homepage    = "https://github.com/manrajgrover/py-spinners";
+    license     = licenses.mit;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ freezeboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2215e28f967c..4d78b3e84705 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7013,6 +7013,8 @@ in {
 
   spidev = callPackage ../development/python-modules/spidev { };
 
+  spinners = callPackage ../development/python-modules/spinners { };
+
   splinter = callPackage ../development/python-modules/splinter { };
 
   spotipy = callPackage ../development/python-modules/spotipy { };
