From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-k9s: init at unstable-2023-07-23
Date: Sun, 08 Oct 2023 01:20:50 +0000
Message-ID: <259665.patch.9155750958aa@nixpkgs.nixlore.dev>
In-Reply-To: <259665@nixpkgs.nixlore.dev>
References: <259665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259665/commits/9155750958aa434a825aa6491c748516cb7ba1b5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-k9s/default.nix | 40 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-k9s/default.nix

diff --git a/pkgs/data/themes/catppuccin-k9s/default.nix b/pkgs/data/themes/catppuccin-k9s/default.nix
new file mode 100644
index 000000000000..89767e37792b
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-k9s/default.nix
@@ -0,0 +1,40 @@
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+, variant ? "macchiato"
+}:
+let
+  pname = "catppuccin-k9s";
+  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
+in
+lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+
+stdenvNoCC.mkDerivation {
+  inherit pname;
+  version = "unstable-2023-07-23";
+
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "k9s";
+    rev = "516f44dd1a6680357cb30d96f7e656b653aa5059";
+    hash = "sha256-PtBJRBNbLkj7D2ko7ebpEjbfK9Ywjs7zbE+Y8FQVEfA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp "dist/${variant}.yml" $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for k9s";
+    homepage = "https://github.com/catppuccin/k9s";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..8087575e653b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -436,6 +436,8 @@ with pkgs;
 
   catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
 
+  catppuccin-k9s = callPackage ../data/themes/catppuccin-k9s { };
+
   catppuccin-kde = callPackage ../data/themes/catppuccin-kde { };
 
   catppuccin-kvantum = callPackage ../data/themes/catppuccin-kvantum { };
