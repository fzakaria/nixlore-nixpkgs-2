From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.x21: init at 0.3.3
Date: Mon, 15 Aug 2022 08:31:32 +0000
Message-ID: <186765.patch.fec5e33991ba@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765/commits/fec5e33991baca7572a3cdd87797e48574fbecb0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/x21/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/x21/default.nix

diff --git a/pkgs/development/python-modules/x21/default.nix b/pkgs/development/python-modules/x21/default.nix
new file mode 100644
index 000000000000..1ce7edc604f7
--- /dev/null
+++ b/pkgs/development/python-modules/x21/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, glib
+, autoPatchelfHook
+}:
+
+buildPythonPackage rec {
+  pname = "x21";
+  version = "0.3.3";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/ad/b1/56beb31fdc87ef8599522173c65b37629e01fb9a93a5eb6060d83c00933d/x21-0.3.3-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
+    sha256 = "sha256-j0C6R+/FVqrgQAveu8MigatLWGyTmdpPMH/9+AsDpPg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  propagatedBuildInputs = [ glib ];
+
+  pythonImportsCheck = [ "x21" ];
+
+  meta = with lib; {
+    description = "Meshzoo dependency";
+    homepage = "https://pypi.org/project/x21";
+    # Unspecified license therefore unfree
+    license = licenses.unfree;
+    maintainers = with maintainers; [ onny ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecb686aba5c0..608acae9ce55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11593,6 +11593,8 @@ in {
 
   x11_hash = callPackage ../development/python-modules/x11_hash { };
 
+  x21 = callPackage ../development/python-modules/x21 { };
+
   x256 = callPackage ../development/python-modules/x256 { };
 
   xapian = callPackage ../development/python-modules/xapian {
