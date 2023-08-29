From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timedoctor-desktop: init at 3.12.16
Date: Tue, 29 Aug 2023 21:20:51 +0000
Message-ID: <252215.patch.d40257a5de27@nixpkgs.nixlore.dev>
In-Reply-To: <252215@nixpkgs.nixlore.dev>
References: <252215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252215/commits/d40257a5de27323156eb047f375a4c1dbbb89474
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/timedoctor-desktop/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/office/timedoctor-desktop/default.nix

diff --git a/pkgs/applications/office/timedoctor-desktop/default.nix b/pkgs/applications/office/timedoctor-desktop/default.nix
new file mode 100644
index 0000000000000..9460c599ee9a2
--- /dev/null
+++ b/pkgs/applications/office/timedoctor-desktop/default.nix
@@ -0,0 +1,42 @@
+{ appimageTools
+, fetchurl
+, lib
+, makeWrapper
+}:
+
+let
+  pname = "timedoctor-desktop";
+  version = "3.12.16";
+
+  src = fetchurl {
+    url = "https://repo2.timedoctor.com/td-desktop-hybrid/prod/v${version}/timedoctor-desktop_${version}_linux-x86_64.AppImage";
+    hash = "sha256-EodbUs88REwa3JMy2/reHcxLwvNaPtVKZDIkLPd11BU=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mv $out/bin/{${pname}-${version},${pname}}
+    install -Dm444 ${appimageContents}/timedoctor-desktop.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/timedoctor-desktop.png -t $out/share/pixmaps
+    substituteInPlace $out/share/applications/timedoctor-desktop.desktop \
+      --replace 'Exec=AppRun' 'Exec=timedoctor-desktop'
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram "$out/bin/timedoctor-desktop" \
+      --add-flags "--disable-gpu-sandbox"
+  '';
+
+  extraPkgs = _: with _; [
+    (libjpeg.override { enableJpeg8 = true; })
+  ];
+
+  meta = with lib; {
+    description = "Employee time tracking software (Time Doctor Classic)";
+    homepage = "https://www.timedoctor.com";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ surfaceflinger ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 83449b854cba2..656164b337740 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1728,7 +1728,7 @@ mapAliases ({
   thunderbird-bin-68 = thunderbird-68;
   thunderbird-wayland = thunderbird; # Added 2022-11-15
   timescale-prometheus = promscale; # Added 2020-09-29
-  timedoctor = throw "'timedoctor' has been removed from nixpkgs"; # Added 2022-10-09
+  timedoctor = timedoctor-desktop; # Added 2023-08-29
   timetable = throw "timetable has been removed, as the upstream project has been abandoned"; # Added 2021-09-05
   tinygltf = throw "TinyglTF has been embedded in draco due to lack of other users and compatibility breaks."; # Added 2023-06-25
   tixati = throw "'tixati' has been removed from nixpkgs as it is unfree and unmaintained"; # Added 2023-03-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4667a8bc4cf7..4172cc1dd5490 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3078,6 +3078,8 @@ with pkgs;
 
   termsyn = callPackage ../data/fonts/termsyn { };
 
+  timedoctor-desktop = callPackage ../applications/office/timedoctor-desktop { };
+
   tvnamer = callPackage ../tools/misc/tvnamer { };
 
   twine = with python3Packages; toPythonApplication twine;
