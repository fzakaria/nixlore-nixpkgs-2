From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: init at 22.03.21.2
Date: Wed, 22 Mar 2023 11:20:08 +0000
Message-ID: <222523.patch.0350b513159e@nixpkgs.nixlore.dev>
In-Reply-To: <222523@nixpkgs.nixlore.dev>
References: <222523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222523/commits/0350b513159e2e4b32741d839c814c5d9241bb2c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another TeX contender.
---
 pkgs/tools/typesetting/typst/default.nix | 43 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/typesetting/typst/default.nix

diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
new file mode 100644
index 000000000000..4830896e7f11
--- /dev/null
+++ b/pkgs/tools/typesetting/typst/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+}:
+
+let
+  pname = "typst";
+  version = "22.03.21.2";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "typst";
+    repo = "typst";
+    rev = builtins.replaceStrings ["."] ["-"] version;
+    hash = "sha256-bJPGs/Bd9nKYDrCCaFT+20+1wTN4YdkV8bGrtOCR4tM=";
+  };
+
+  cargoHash = "sha256-tw1OvhTAzB13VSqGa+0mk8sTLRzq9r7tXtYI3Sk7Vyg=";
+
+  cargoBuildFlags = [ "-p typst-cli" ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://typst.app/";
+    description = "A new markup-based typesetting system that is powerful and easy to learn";
+    longDescription = ''
+      Typst is a new markup-based typsetting system that is designed to be as
+      powerful as LaTeX while being much easier to learn and use. Typst has:
+      - Built-in markup for the most common formatting tasks
+      - Flexible functions for everything else
+      - A tightly integrated scripting system
+      - Math typesetting, bibliography management, and more
+      - Fast compile times thanks to incremental compilation
+      - Friendly error messages in case something goes wrong
+    '';
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f135e31d6c5f..e9694e4bba93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4751,6 +4751,8 @@ with pkgs;
 
   fsql = callPackage ../tools/misc/fsql { };
 
+  typst = callPackage ../tools/typesetting/typst { };
+
   ### TOOLS/TYPESETTING/TEX
 
   advi = callPackage ../tools/typesetting/tex/advi { };
