From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] epub-thumbnailer: init at 486111b
Date: Thu, 24 Mar 2022 02:11:33 +0000
Message-ID: <165544.patch.e3b94d297724@nixpkgs.nixlore.dev>
In-Reply-To: <165544@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544/commits/e3b94d297724ad2341c7ba6a3812ebb4899d5e95
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/epub-thumbnailer/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/graphics/epub-thumbnailer/default.nix

diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
new file mode 100644
index 000000000000..d4ff88126e41
--- /dev/null
+++ b/pkgs/tools/graphics/epub-thumbnailer/default.nix
@@ -0,0 +1,33 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "epub-thumbnailer";
+  version = "486111b";
+
+  src = fetchFromGitHub {
+    owner = "marianosimone";
+    repo = pname;
+    rev = version;
+    sha256 = "0mv0zd74g4xfi2pvl8k0z6qvf1987lwk47ia8cyr51capk95p4rp";
+  };
+
+  dontBuild = true;
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [ pillow ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 src/epub-thumbnailer.py $out/bin/epub-thumbnailer
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/marianosimone/epub-thumbnailer";
+    description = "Script to extract the cover of an epub book and create a thumbnail for it";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ atila ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 705900fdbd0e..bc1e42fefb73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5056,6 +5056,8 @@ with pkgs;
 
   epubcheck = callPackage ../tools/text/epubcheck { };
 
+  epub-thumbnailer = callPackage ../tools/graphics/epub-thumbnailer { };
+
   luckybackup = libsForQt5.callPackage ../tools/backup/luckybackup {
     ssh = openssh;
   };
