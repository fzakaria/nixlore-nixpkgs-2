From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-bottom: init at unstable-2022-12-29
Date: Sun, 08 Oct 2023 01:10:06 +0000
Message-ID: <259664.patch.88b5d142e854@nixpkgs.nixlore.dev>
In-Reply-To: <259664@nixpkgs.nixlore.dev>
References: <259664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259664/commits/88b5d142e854d3736fc872a5cf800109d49532d2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/themes/catppuccin-bottom/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-bottom/default.nix

diff --git a/pkgs/data/themes/catppuccin-bottom/default.nix b/pkgs/data/themes/catppuccin-bottom/default.nix
new file mode 100644
index 000000000000..4b394068a12d
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-bottom/default.nix
@@ -0,0 +1,39 @@
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+, variant ? "macchiato"
+}:
+let
+  pname = "catppuccin-bottom";
+  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
+in
+lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+
+stdenvNoCC.mkDerivation {
+  inherit pname;
+  version = "unstable-2022-12-29";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "bottom";
+    rev = "c0efe9025f62f618a407999d89b04a231ba99c92";
+    hash = "sha256-VaHX2I/Gn82wJWzybpWNqU3dPi3206xItOlt0iF6VVQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp "themes/${variant}.toml" $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for bottom";
+    homepage = "https://github.com/catppuccin/bottom";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..d77765431f2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -432,6 +432,8 @@ with pkgs;
 
   catppuccin-bat = callPackage ../data/themes/catppuccin-bat { };
 
+  catppuccin-bottom = callPackage ../data/themes/catppuccin-bottom { };
+
   catppuccin-catwalk = callPackage ../development/tools/misc/catppuccin-catwalk { };
 
   catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
