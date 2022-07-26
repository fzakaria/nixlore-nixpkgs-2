From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.soundcloud-v2: init at 1.3.1
Date: Tue, 26 Jul 2022 11:44:44 +0000
Message-ID: <182961.patch.fefa4ba24776@nixpkgs.nixlore.dev>
In-Reply-To: <182961@nixpkgs.nixlore.dev>
References: <182961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182961/commits/fefa4ba247767727d6992f400466c2904d1ef467
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/soundcloud-v2/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/soundcloud-v2/default.nix

diff --git a/pkgs/development/python-modules/soundcloud-v2/default.nix b/pkgs/development/python-modules/soundcloud-v2/default.nix
new file mode 100644
index 000000000000..ca21c4cebb8e
--- /dev/null
+++ b/pkgs/development/python-modules/soundcloud-v2/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dacite
+, python-dateutil
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "soundcloud-v2";
+  version = "1.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9a9c12aa22e71566e2ca6015267cabc1856afd79fa458f0fc43c44872c184741";
+  };
+
+  propagatedBuildInputs = [
+    dacite
+    python-dateutil
+    requests
+  ];
+
+  # tests require network
+  doCheck = false;
+
+  pythonImportsCheck = [ "soundcloud" ];
+
+  meta = with lib; {
+    description = "Python wrapper for the v2 SoundCloud API";
+    homepage = "https://github.com/7x11x13/soundcloud.py";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 468f80eaba13..69627c56b40a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9986,6 +9986,8 @@ in {
 
   sortedcontainers = callPackage ../development/python-modules/sortedcontainers { };
 
+  soundcloud-v2 = callPackage ../development/python-modules/soundcloud-v2 { };
+
   sounddevice = callPackage ../development/python-modules/sounddevice { };
 
   soundfile = callPackage ../development/python-modules/soundfile { };
