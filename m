From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deemix: init at 2.0.16
Date: Sun, 10 Jan 2021 13:05:44 +0000
Message-ID: <108942.patch.dc06b573bddc@nixpkgs.nixlore.dev>
In-Reply-To: <108942@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942/commits/dc06b573bddce7d2087e73c19f73b5ae6f404d8c
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deemix/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/deemix/default.nix

diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
new file mode 100644
index 000000000000..7c758e9f181b
--- /dev/null
+++ b/pkgs/development/python-modules/deemix/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, click
+, pycryptodomex
+, mutagen
+, requests
+, spotipy
+, deezer-py
+}:
+
+buildPythonPackage rec {
+  pname = "deemix";
+  version = "2.0.16";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "CYKcblb8nRTpmdPUqOxZxF9hZZa+CMGfmF0oQEr/tmA=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    pycryptodomex
+    mutagen
+    requests
+    spotipy
+    deezer-py
+  ];
+
+  doCheck = false; # tcp: protocol not found
+  pythonImportsCheck = [ "deemix" ];
+
+  meta = with lib; {
+    description = "deezer downloader built from the ashes of Deezloader Remix";
+    homepage = "https://git.rip/RemixDev/deemix";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ luc65r ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c22045dcac1..8156535b7caf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3816,6 +3816,8 @@ in
 
   debootstrap = callPackage ../tools/misc/debootstrap { };
 
+  deemix = with python3Packages; toPythonApplication deemix;
+
   deer = callPackage ../shells/zsh/zsh-deer { };
 
   delta = callPackage ../applications/version-management/git-and-tools/delta {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9aed5c7d702b..299557b25739 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1729,6 +1729,8 @@ in {
 
   decorator = callPackage ../development/python-modules/decorator { };
 
+  deemix = callPackage ../development/python-modules/deemix { };
+
   deep_merge = callPackage ../development/python-modules/deep_merge { };
 
   deepdiff = callPackage ../development/python-modules/deepdiff { };
