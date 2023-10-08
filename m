From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-lazygit: init at unstable-2023-09-19
Date: Sun, 08 Oct 2023 20:09:36 +0000
Message-ID: <259831.patch.5b4b3db25320@nixpkgs.nixlore.dev>
In-Reply-To: <259831@nixpkgs.nixlore.dev>
References: <259831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259831/commits/5b4b3db25320f2f89d7e3d263e2c56d78454a804
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/catppuccin-lazygit/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-lazygit/default.nix

diff --git a/pkgs/data/themes/catppuccin-lazygit/default.nix b/pkgs/data/themes/catppuccin-lazygit/default.nix
new file mode 100644
index 000000000000..8f8548a968e8
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-lazygit/default.nix
@@ -0,0 +1,43 @@
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+, accent ? "blue"
+, variant ? "macchiato"
+}:
+let
+  pname = "catppuccin-lazygit";
+  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
+  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
+in
+lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
+lib.checkListOfEnum "${pname}: color accent" validAccents [ accent ]
+
+stdenvNoCC.mkDerivation {
+  inherit pname;
+  version = "unstable-2023-09-19";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "lazygit";
+    rev = "0543c28e8af1a935f8c512ad9451facbcc17d8a8";
+    hash = "sha256-OVihY5E+elPKag2H4RyWiSv+MdIqHtfGNM3/1u2ik6U=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{themes,themes-mergable}
+    cp "themes/${variant}/${variant}-${accent}.yml" $out/themes/
+    cp "themes-mergable/${variant}/${variant}-${accent}.yml" $out/themes-mergable/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for lazygit";
+    homepage = "https://github.com/catppuccin/lazygit";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ca8b1f03f2..94656cc671f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -440,6 +440,8 @@ with pkgs;
 
   catppuccin-kvantum = callPackage ../data/themes/catppuccin-kvantum { };
 
+  catppuccin-lazygit = callPackage ../data/themes/catppuccin-lazygit { };
+
   catppuccin-papirus-folders = callPackage ../data/icons/catppuccin-papirus-folders { };
 
   catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
