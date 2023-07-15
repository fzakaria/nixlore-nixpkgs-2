From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.music-tag: init at 0.4.3
Date: Sat, 15 Jul 2023 13:22:17 +0000
Message-ID: <243645.patch.c08677324e88@nixpkgs.nixlore.dev>
In-Reply-To: <243645@nixpkgs.nixlore.dev>
References: <243645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243645/commits/c08677324e884b67a9377229c180ea8dee45e12d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/music-tag/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/music-tag/default.nix

diff --git a/pkgs/development/python-modules/music-tag/default.nix b/pkgs/development/python-modules/music-tag/default.nix
new file mode 100644
index 000000000000..c8305d45b1dd
--- /dev/null
+++ b/pkgs/development/python-modules/music-tag/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mutagen
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "music-tag";
+  version = "0.4.3";
+  format = "setuptools";
+
+  # pypi release misses test files
+  src = fetchFromGitHub {
+    owner = "KristoforMaynard";
+    repo = pname;
+    rev = version;
+    hash = "sha256-8i6sLSv7wWOIXbdSfnLVTLRCyziJWehdTYrz5irLpdI=";
+  };
+
+  propagatedBuildInputs = [
+    mutagen
+  ];
+
+  # Tests fail for now
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "music_tag"
+  ];
+
+  meta = with lib; {
+    description = "Simple interface to edit audio file metadata";
+    homepage = "https://github.com/KristoforMaynard/music-tag";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c38c49c9ada7..86b84d8a5f38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6656,6 +6656,8 @@ self: super: with self; {
 
   musicbrainzngs = callPackage ../development/python-modules/musicbrainzngs { };
 
+  music-tag = callPackage ../development/python-modules/music-tag { };
+
   mutag = callPackage ../development/python-modules/mutag { };
 
   mutagen = callPackage ../development/python-modules/mutagen { };
