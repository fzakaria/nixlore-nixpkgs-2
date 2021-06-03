From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kalk -> kalker
Date: Thu, 03 Jun 2021 19:31:13 +0000
Message-ID: <125555.patch.3f297bfcbb20@nixpkgs.nixlore.dev>
In-Reply-To: <125555@nixpkgs.nixlore.dev>
References: <125555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125555/commits/3f297bfcbb2078ae32491bea2db2dfa38c5a8ac5
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kalk/default.nix   | 38 ------------------------------
 pkgs/tools/misc/kalker/default.nix | 38 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |  1 +
 pkgs/top-level/all-packages.nix    |  2 +-
 4 files changed, 40 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/tools/misc/kalk/default.nix
 create mode 100644 pkgs/tools/misc/kalker/default.nix

diff --git a/pkgs/tools/misc/kalk/default.nix b/pkgs/tools/misc/kalk/default.nix
deleted file mode 100644
index 44b3e3b14a3f..000000000000
--- a/pkgs/tools/misc/kalk/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, fetchFromGitHub
-, m4
-, rustPlatform
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "kalk";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "PaddiM8";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-1iZvp30/V0bw9NBxiKNiDgOMYJkDsGhTGdBsAPggdEg=";
-  };
-
-  cargoSha256 = "sha256-qHXlhKeuDpebpbbGr34Uvwyg//HdCL0UoTqRf9vEfmE=";
-
-  nativeBuildInputs = [ m4 ];
-
-  outputs = [ "out" "lib" ];
-
-  postInstall = ''
-    moveToOutput "lib" "$lib"
-  '';
-
-  meta = with lib; {
-    homepage = "https://kalk.strct.net";
-    changelog = "https://github.com/PaddiM8/kalk/releases/tag/v${version}";
-    description = "A command line calculator";
-    longDescription = ''
-      A command line calculator that supports math-like syntax with user-defined
-      variables, functions, derivation, integration, and complex numbers
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ lovesegfault ];
-  };
-}
diff --git a/pkgs/tools/misc/kalker/default.nix b/pkgs/tools/misc/kalker/default.nix
new file mode 100644
index 000000000000..503edb910f0c
--- /dev/null
+++ b/pkgs/tools/misc/kalker/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, m4
+, rustPlatform
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "kalker";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "PaddiM8";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-1iZvp30/V0bw9NBxiKNiDgOMYJkDsGhTGdBsAPggdEg=";
+  };
+
+  cargoSha256 = "sha256-fBWnMlOLgwrOBPS2GIfOUDHQHcMMaU5r9JZVMbA+W58=";
+
+  nativeBuildInputs = [ m4 ];
+
+  outputs = [ "out" "lib" ];
+
+  postInstall = ''
+    moveToOutput "lib" "$lib"
+  '';
+
+  meta = with lib; {
+    homepage = "https://kalker.strct.net";
+    changelog = "https://github.com/PaddiM8/kalker/releases/tag/v${version}";
+    description = "A command line calculator";
+    longDescription = ''
+      A command line calculator that supports math-like syntax with user-defined
+      variables, functions, derivation, integration, and complex numbers
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ lovesegfault ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ba631bb45ec5..351e3025dede 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -340,6 +340,7 @@ mapAliases ({
   jikes = throw "jikes was deprecated on 2019-10-07: abandoned by upstream";
   joseki = apache-jena-fuseki; # added 2016-02-28
   json_glib = json-glib; # added 2018-02-25
+  kalk = kalker; # added 2021-06-03
   kdecoration-viewer = throw "kdecoration-viewer has been removed from nixpkgs, as there is no upstream activity"; # 2020-06-16
   k9copy = throw "k9copy has been removed from nixpkgs, as there is no upstream activity"; # 2020-11-06
   kodiGBM = kodi-gbm;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e35b0a197ab..66152153fc76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2845,7 +2845,7 @@ in
 
   kaldi = callPackage ../tools/audio/kaldi { };
 
-  kalk = callPackage ../tools/misc/kalk { };
+  kalker = callPackage ../tools/misc/kalker { };
 
   kisslicer = callPackage ../tools/misc/kisslicer { };
 
