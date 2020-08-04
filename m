From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Tue, 04 Aug 2020 14:11:30 +0000
Message-ID: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
In-Reply-To: <94661@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661/commits/39fa7a0a75e04cd0414a5259ae43705766fbf479
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iterfzf/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/iterfzf/default.nix

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
new file mode 100644
index 000000000000..a766a2b6ca83
--- /dev/null
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fzf, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "iterfzf";
+  version = "0.5.0.20.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0by5pk7w1j2xzhj4l0nw09sz9025pdskbf1b7k87kfkwgbc08vrb";
+  };
+
+  prePatch = ''
+    substituteInPlace iterfzf/__init__.py \
+                      --replace "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else 'fzf'" \
+                      "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else '${fzf}/bin/fzf'"
+  '';
+
+  pythonImportsCheck = [ "iterfzf" ];
+
+  meta = with lib; {
+    description = "Pythonic interface to fzf";
+    homepage = "https://github.com/dahlia/iterfzf";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ swflint ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 453634d68afe..b7fd71eaa657 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3213,6 +3213,8 @@ in {
 
   itemloaders = callPackage ../development/python-modules/itemloaders { };
 
+  iterfzf = callPackage ../development/python-modules/iterfzf { };
+
   iterm2 = callPackage ../development/python-modules/iterm2 { };
 
   itsdangerous = callPackage ../development/python-modules/itsdangerous { };
