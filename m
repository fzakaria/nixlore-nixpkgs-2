From: "pkharvey" <kayharvey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:33:41 +0000
Message-ID: <192787.patch.07030cd3c586@nixpkgs.nixlore.dev>
In-Reply-To: <192787@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787/commits/07030cd3c586352d2338dc4fc4f4a5c5e6319602
X-GitHub-Login: pkharvey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/glasstty-ttf/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/data/fonts/glasstty-ttf/default.nix

diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
new file mode 100644
index 000000000000..1c64c3227c51
--- /dev/null
+++ b/pkgs/data/fonts/glasstty-ttf/default.nix
@@ -0,0 +1,18 @@
+{ runCommand, fetchurl, lib }:
+runCommand "glasstty-ttf" {
+  src = fetchurl {
+    url = "https://github.com/svofski/glasstty/raw/2c47ac1a0065f8b12d9732257993833d8227e3e5/Glass_TTY_VT220.ttf";
+    sha256 = "sha256-2NYJaSWNr1Seuqdd7nLjA7tAMs/SAvl3uAe3uDoLLO4=";
+  };
+  meta = with lib; {
+    maintainers = [ maintainers.pkharvey ];
+    homepage = "https://github.com/svofski/glasstty";
+    license = licenses.unlicense;
+    platforms = platforms.all;
+    description = "TrueType VT220 font";
+  };
+}
+''
+  mkdir -p $out/share/fonts/truetype
+  cp $src $out/share/fonts/truetype/Glass_TTY_VT220.ttf
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16a816ef2f09..b9d4267e9602 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2580,6 +2580,8 @@ with pkgs;
 
   glasgow = with python3Packages; toPythonApplication glasgow;
 
+  glasstty-ttf = callPackage ../data/fonts/glasstty-ttf { };
+
   gmid = callPackage ../servers/gemini/gmid { };
 
   gmni = callPackage ../applications/networking/browsers/gmni { };
