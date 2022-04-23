From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epub-thumbnailer: init unstable-2022-04-22
Date: Sat, 23 Apr 2022 01:24:25 +0000
Message-ID: <169883.patch.023a0686e575@nixpkgs.nixlore.dev>
In-Reply-To: <169883@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883/commits/023a0686e57544dc558779cf43e5d038354cd64f
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/epub-thumbnailer/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/graphics/epub-thumbnailer/default.nix

diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
new file mode 100644
index 000000000000..fd1b3ae655ba
--- /dev/null
+++ b/pkgs/tools/graphics/epub-thumbnailer/default.nix
@@ -0,0 +1,34 @@
+{ lib, python3Packages, fetchFromGitHub, pillow }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "epub-thumbnailer";
+  version = "unstable-2022-02-10";
+
+  src = fetchFromGitHub {
+    owner = "marianosimone";
+    repo = pname;
+    rev = "486111b27d192c27011229dc696e9179f59b0eab";
+    sha256 = "0mv0zd74g4xfi2pvl8k0z6qvf1987lwk47ia8cyr51capk95p4rp";
+  };
+
+  # The installer is a simple python script, so no tests nor build steps are necessary
+  dontBuild = true;
+  doCheck = false;
+
+  propagatedBuildInputs = [ pillow ];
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
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ atila ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d72316c089c9..58fb71cb0773 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5295,6 +5295,8 @@ with pkgs;
 
   epubcheck = callPackage ../tools/text/epubcheck { };
 
+  epub-thumbnailer = python3Packages.callPackage ../tools/graphics/epub-thumbnailer { };
+
   evil-winrm = callPackage ../tools/security/evil-winrm { };
 
   luckybackup = libsForQt5.callPackage ../tools/backup/luckybackup {
