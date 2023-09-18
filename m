From: "Jack Connors" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-sddm: init at unstable-2023-08-08
Date: Mon, 18 Sep 2023 05:20:29 +0000
Message-ID: <255808.patch.6518ca2f6e57@nixpkgs.nixlore.dev>
In-Reply-To: <255808@nixpkgs.nixlore.dev>
References: <255808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255808/commits/6518ca2f6e57ee27876fef6f1e72b40cad0fbd04
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-sddm/default.nix | 98 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-sddm/default.nix

diff --git a/pkgs/data/themes/catppuccin-sddm/default.nix b/pkgs/data/themes/catppuccin-sddm/default.nix
new file mode 100644
index 000000000000..9980f67895d0
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-sddm/default.nix
@@ -0,0 +1,98 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qtsvg
+, qtquickcontrols2
+, qtgraphicaleffects
+, flavor ? "mocha"
+, themeConfig ? { }
+}:
+
+let
+  customToString = x:
+    if builtins.isInt x then toString x
+    else if builtins.isBool x then "\"${lib.boolToString x}\""
+    else "\"${toString x}\"";
+  configLines = lib.mapAttrsToList (name: value: lib.nameValuePair name value) themeConfig;
+  configureTheme = ''
+    for style_dir in src/catppuccin-{latte,frappe,macchiato,mocha}; do
+      cp $style_dir/theme.conf $style_dir/theme.conf.orig
+      ${lib.concatMapStringsSep "\n"
+        (configLine: ''
+          grep -q '^${configLine.name}=' $style_dir/theme.conf || echo '${configLine.name}=' >> "$style_dir/theme.conf"
+          sed -i -e 's/^${configLine.name}=.*$/${configLine.name}=${lib.escape [ "/" "&" "\\"] (customToString configLine.value)}/' $style_dir/theme.conf
+        '')
+        configLines}
+    done
+  '';
+
+  validFlavors = [ "latte" "frappe" "macchiato" "mocha" ];
+  pname = "catppuccin-sddm";
+in
+
+lib.checkListOfEnum "${pname}: flavor" validFlavors [ flavor ]
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  version = "unstable-2023-08-08";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "sddm";
+    rev = "7fc67d1027cdb7f4d833c5d23a8c34a0029b0661";
+    hash = "sha256-SjYwyUvvx/ageqVH5MmYmHNRKNvvnF3DYMJ/f2/L+Go=";
+  };
+
+  propagatedBuildInputs = [
+    qtsvg
+    qtquickcontrols2
+    qtgraphicaleffects
+  ];
+
+  dontWrapQtApps = true;
+
+  preInstall = configureTheme;
+
+  postInstall = ''
+    mkdir -p $out/share/sddm/themes
+
+    mv src/catppuccin-${flavor} $out/share/sddm/themes/catppuccin-${flavor}
+  '';
+
+  postFixup = ''
+    mkdir -p $out/nix-support
+
+    echo ${qtsvg} >> $out/nix-support/propagated-user-env-packages
+    echo ${qtquickcontrols2} >> $out/nix-support/propagated-user-env-packages
+    echo ${qtgraphicaleffects} >> $out/nix-support/propagated-user-env-packages
+  '';
+
+  meta = with lib; {
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ gigglesquid ];
+    platforms = platforms.linux;
+    homepage = "https://github.com/catppuccin/sddm";
+    description = "Soothing pastel theme for SDDM";
+     longDescription = ''
+       Installs one of the Latte, Frappé, Macchiato, or Mocha flavors, including dependencies via propagated-user-env-packages.
+       Defaults to Mocha flavor.
+
+       Available SDDM themes: `catppuccin-latte` `catppuccin-frappe` `catppuccin-macchiato` `catppuccin-mocha`.
+
+      `flavor` can be set to select the catppuccin flavor to install
+       Valid values are: `latte` `frappe` `macchiato` `mocha`.
+
+      `themeConfig` can be set to adjust vaulues as per https://github.com/catppuccin/sddm#configuration.
+       All values should be strings with the exception of FontSize, which should be an int (Bools can also be bools).
+       ---
+       Example:
+       ```
+       environment.systemPackages = with pkgs; [
+         (catppuccin-sddm { flavor = "mocha"; themeConfig = { Font = "Some Other Font"; FontSize = 10; ClockEnabled = "false"; }; })
+       ];
+
+       services.xserver.displayManager.sddm.theme = "catppuccin-mocha";
+       ```
+    '';
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cf0a108884c..addf7d087209 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -437,6 +437,8 @@ with pkgs;
 
   catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
 
+  catppuccin-sddm = libsForQt5.callPackage ../data/themes/catppuccin-sddm { };
+
   catppuccin-sddm-corners = callPackage ../data/themes/catppuccin-sddm-corners { };
 
   btdu = callPackage ../tools/misc/btdu { };
