From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.notmuch2: init at 0.31
Date: Sun, 08 Nov 2020 17:40:29 +0000
Message-ID: <103157.patch.d201812cfb6d@nixpkgs.nixlore.dev>
In-Reply-To: <103157@nixpkgs.nixlore.dev>
References: <103157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103157/commits/d201812cfb6dabd20f390320901b19fc79ca035c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generates bindings via cffi
---
 pkgs/development/python-modules/notmuch/2.nix | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/notmuch/2.nix

diff --git a/pkgs/development/python-modules/notmuch/2.nix b/pkgs/development/python-modules/notmuch/2.nix
new file mode 100644
index 000000000000..593eed6c2514
--- /dev/null
+++ b/pkgs/development/python-modules/notmuch/2.nix
@@ -0,0 +1,22 @@
+{ stdenv
+, buildPythonPackage
+, notmuch
+, python
+, cffi
+}:
+
+buildPythonPackage {
+  pname = "notmuch2";
+  inherit (notmuch) version src;
+
+  sourceRoot = "${notmuch.src.name}/bindings/python-cffi";
+
+  buildInputs = [ python notmuch cffi ];
+
+  meta = with stdenv.lib; {
+    description = "Pythonic bindings for the notmuch mail database using CFFI";
+    homepage = "https://notmuchmail.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ teto ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 701d756e38d2..16b1767f3294 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4114,6 +4114,7 @@ in {
   notify-py = callPackage ../development/python-modules/notify-py { };
 
   notmuch = callPackage ../development/python-modules/notmuch { inherit (pkgs) notmuch; };
+  notmuch2 = callPackage ../development/python-modules/notmuch/2.nix { inherit (pkgs) notmuch; };
 
   nototools = callPackage ../data/fonts/noto-fonts/tools.nix { };
 
