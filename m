From: "Jonas Weissensel" <gitlab@jonasweissensel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] c-lolcat: init at 1.4
Date: Sun, 09 Apr 2023 19:17:44 +0000
Message-ID: <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
In-Reply-To: <225482@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482/commits/3d08a3ca48f377051624673c20d8cb4f7956f799
X-GitHub-Login: joWeiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/c-lolcat/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/c-lolcat/default.nix

diff --git a/pkgs/tools/misc/c-lolcat/default.nix b/pkgs/tools/misc/c-lolcat/default.nix
new file mode 100644
index 000000000000..cda49d7e0117
--- /dev/null
+++ b/pkgs/tools/misc/c-lolcat/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation rec {
+  pname = "c-lolcat";
+  version = "1.4";
+  src = fetchFromGitHub {
+    owner = "jaseg";
+    repo = "lolcat";
+    rev = "v${version}";
+    sha256 = "+Lx6ph77Yzl4BJLgV4SE8jLe757YMCotEOiLAwgK3XM=";
+  };
+  installPhase = ''
+    mkdir -p $out/bin
+    make DESTDIR=$out/bin install
+  '';
+
+  meta = with lib; {
+    description = "High-performance implementation of https://github.com/busyloop/lolcat";
+    homepage = "https://github.com/jaseg/lolcat";
+    license = licenses.wtfpl;
+    maintainers = with lib.maintainers; [joweiss];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ccf3d838138..e895894f227b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6407,6 +6407,8 @@ with pkgs;
 
   cloc = callPackage ../tools/misc/cloc { };
 
+  c-lolcat = callPackage ../tools/misc/c-lolcat { };
+  
   clolcat = callPackage ../tools/misc/clolcat { };
 
   cloog = callPackage ../development/libraries/cloog {
