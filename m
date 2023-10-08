From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-btop: init at 1.0.0
Date: Sun, 08 Oct 2023 00:42:41 +0000
Message-ID: <259661.patch.60173c9eec87@nixpkgs.nixlore.dev>
In-Reply-To: <259661@nixpkgs.nixlore.dev>
References: <259661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259661/commits/60173c9eec877595a27e81837aebe4c7df5a29b3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-btop/default.nix | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-btop/default.nix

diff --git a/pkgs/data/themes/catppuccin-btop/default.nix b/pkgs/data/themes/catppuccin-btop/default.nix
new file mode 100644
index 000000000000..6bd967b32bba
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-btop/default.nix
@@ -0,0 +1,39 @@
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+, variant ? "macchiato"
+}:
+let
+  pname = "catppuccin-btop";
+  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
+in
+lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname;
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "btop";
+    rev = finalAttrs.version;
+    hash = "sha256-J3UezOQMDdxpflGax0rGBF/XMiKqdqZXuX4KMVGTxFk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp "themes/catppuccin_${variant}.theme" $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for btop";
+    homepage = "https://github.com/catppuccin/btop";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..9ca649622984 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -432,6 +432,8 @@ with pkgs;
 
   catppuccin-bat = callPackage ../data/themes/catppuccin-bat { };
 
+  catppuccin-btop = callPackage ../data/themes/catppuccin-btop { };
+
   catppuccin-catwalk = callPackage ../development/tools/misc/catppuccin-catwalk { };
 
   catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
