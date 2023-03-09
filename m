From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gladtex: init at unstable-2023-01-22
Date: Thu, 09 Mar 2023 05:47:51 +0000
Message-ID: <220276.patch.59ba175a2beb@nixpkgs.nixlore.dev>
In-Reply-To: <220276@nixpkgs.nixlore.dev>
References: <220276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220276/commits/59ba175a2beb4f41651da9e33539ad35fd07a51b
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/gladtex/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/gladtex/default.nix

diff --git a/pkgs/tools/typesetting/tex/gladtex/default.nix b/pkgs/tools/typesetting/tex/gladtex/default.nix
new file mode 100644
index 000000000000..2d2cd37442f7
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/gladtex/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "gladtex";
+  version = "unstable-2023-01-22";
+
+  src = fetchFromGitHub {
+    owner = "humenda";
+    repo = "GladTeX";
+    rev = "f84e63836622ff1325dfddc7c5649f11a795afa0";
+    sha256 = "sha256-B5sNEmLO4iIJRDgcPhr9LFKV77dPJws8ITNz4R+FE08=";
+  };
+
+  meta = with lib; {
+    description = "Embed LaTeX formulas into HTML documents as SVG images";
+    homepage = "https://humenda.github.io/GladTeX";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ alyaeanyx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac5d63845a59..a5180d730770 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4732,6 +4732,8 @@ with pkgs;
 
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
+  gladtex = callPackage ../tools/typesetting/tex/gladtex { };
+
   latexrun = callPackage ../tools/typesetting/tex/latexrun { };
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
