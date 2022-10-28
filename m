From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-material-color: init at 0.2.1
Date: Fri, 28 Oct 2022 14:44:29 +0000
Message-ID: <198291.patch.acd35fc93ddc@nixpkgs.nixlore.dev>
In-Reply-To: <198291@nixpkgs.nixlore.dev>
References: <198291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198291/commits/acd35fc93ddc555ed0b090ba0ae1b0e820e48592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fcitx5/fcitx5-material-color.nix          | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-material-color.nix

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-material-color.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-material-color.nix
new file mode 100644
index 000000000000..e54409a95c21
--- /dev/null
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-material-color.nix
@@ -0,0 +1,36 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "fcitx5-material-color";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "hosxy";
+    repo = "Fcitx5-Material-Color";
+    rev = version;
+    sha256 = "sha256-i9JHIJ+cHLTBZUNzj9Ujl3LIdkCllTWpO1Ta4OT1LTc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 arrow.png radio.png -t $out/share/fcitx5-material-color/
+    for _variant in black blue brown deepPurple indigo orange pink red sakuraPink teal; do
+      _variant_name=Material-Color-$(echo $_variant | sed 's/\b[a-z]/\U&/g')
+      install -dm755 $out/share/fcitx5/themes/$_variant_name/
+      ln -s $out/share/fcitx5-material-color/arrow.png $out/share/fcitx5/themes/$_variant_name/
+      ln -s $out/share/fcitx5-material-color/radio.png $out/share/fcitx5/themes/$_variant_name/
+      install -Dm644 theme-$_variant.conf $out/share/fcitx5/themes/$_variant_name/theme.conf
+      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Material color theme for fcitx5";
+    homepage = "https://github.com/hosxy/Fcitx5-Material-Color";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 368a2ddb9f75..635956115d76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6476,6 +6476,8 @@ with pkgs;
 
   fcitx5-chinese-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
 
+  fcitx5-material-color = callPackage ../tools/inputmethods/fcitx5/fcitx5-material-color.nix { };
+
   fcitx5-mozc = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-mozc.nix {
     abseil-cpp = abseil-cpp.override {
       cxxStandard = "17";
