From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.simpful: init at 2.9.0
Date: Wed, 15 Feb 2023 06:19:52 +0000
Message-ID: <216442.patch.4f4a15da5c18@nixpkgs.nixlore.dev>
In-Reply-To: <216442@nixpkgs.nixlore.dev>
References: <216442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216442/commits/4f4a15da5c1856f6c9e6e053292d5ad74c307fae
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simpful/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/simpful/default.nix

diff --git a/pkgs/development/python-modules/simpful/default.nix b/pkgs/development/python-modules/simpful/default.nix
new file mode 100644
index 000000000000..abb5f7b0193c
--- /dev/null
+++ b/pkgs/development/python-modules/simpful/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, numpy
+, requests
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "simpful";
+  version = "2.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-KbDB/h2rXcnrE3z4rH+tXKREQzmL05F/FKN99tx/VaQ=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    requests
+    scipy
+  ];
+
+  meta = with lib; {
+    description = "A Python library for fuzzy logic";
+    homepage = "https://github.com/aresio/simpful";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 962eefed514d..aa0eac135255 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10570,6 +10570,8 @@ self: super: with self; {
 
   simber = callPackage ../development/python-modules/simber { };
 
+  simpful = callPackage ../development/python-modules/simpful { };
+
   simpleaudio = callPackage ../development/python-modules/simpleaudio { };
 
   simplebayes = callPackage ../development/python-modules/simplebayes { };
