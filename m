From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-sddm: init at unstable-2022-12-03
Date: Mon, 29 May 2023 13:48:13 +0000
Message-ID: <234800.patch.6bd255dee330@nixpkgs.nixlore.dev>
In-Reply-To: <234800@nixpkgs.nixlore.dev>
References: <234800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234800/commits/6bd255dee330bf4b198a7b98d8bf73cd374ee920
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-sddm/default.nix | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-sddm/default.nix

diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
new file mode 100644
index 000000000000..4e718d158d78
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-sddm/default.nix
@@ -0,0 +1,42 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, variant ? "mocha"
+}:
+
+let
+  pname = "catppuccin-sddm";
+  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
+in
+lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+
+stdenvNoCC.mkDerivation {
+  inherit pname;
+  version = "unstable-2022-12-03";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "sddm";
+    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
+    hash = "sha256-ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";
+  };
+
+  sourceRoot = "source/src/catppuccin-${variant}";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/sddm/themes/catppuccin-${variant}
+    cp * $out/share/sddm/themes/catppuccin-${variant}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Soothing pastel theme for SDDM";
+    homepage = "https://github.com/catppuccin/sddm";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ _3JlOy-PYCCKUi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0590d9d12b6..d7c3b648ebee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -407,6 +407,8 @@ with pkgs;
 
   catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
 
+  catppuccin-sddm = callPackage ../data/themes/catppuccin-sddm { };
+
   btdu = callPackage ../tools/misc/btdu { };
 
   ccal = callPackage ../tools/misc/ccal { };
