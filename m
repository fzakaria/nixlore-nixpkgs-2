From: "TheZombie1999" <ninja110tim@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: init at 2.0.1
Date: Thu, 22 Sep 2022 18:58:48 +0000
Message-ID: <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
In-Reply-To: <192465@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465/commits/86eb24108228256fbcf0ad588880f85ce560f594
X-GitHub-Login: TheZombie1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++++
 pkgs/applications/video/upscayl/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/video/upscayl/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db5bdef519f..9c8f98145792 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15105,6 +15105,12 @@
     githubId = 4322055;
     name = "Till Höppner";
   };
+  tim = {
+    name = "Tim Schneider";
+    email = "TimSchneiderMain@hotmail.de";
+    github = "TheZombie1999";
+    githubId = 36491567;
+  };
   timbertson = {
     email = "tim@gfxmonk.net";
     github = "timbertson";
diff --git a/pkgs/applications/video/upscayl/default.nix b/pkgs/applications/video/upscayl/default.nix
new file mode 100644
index 000000000000..0313b3421cb0
--- /dev/null
+++ b/pkgs/applications/video/upscayl/default.nix
@@ -0,0 +1,35 @@
+{appimageTools, fetchurl, lib}:
+
+let
+  pname = "upscayl";
+  version = "2.0.1";
+  src = fetchurl {
+    url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
+    sha256 = "sha256-qsFYWUK5GwuiAaU7Y3tAM8Eea1G+R/MwoDSFUZvo/cM=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  name = pname;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/{applications,pixmaps}
+
+    cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+  '';
+
+  extraPkgs = pkgs: with pkgs; [ vulkan-headers vulkan-loader ];
+
+  meta = with lib; {
+    description = "Free and Open Source AI Image Upscaler";
+    homepage = "https://upscayl.github.io/";
+    maintainers = with maintainers; [ tim ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b3b9f9e41e2..f13742abc880 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27135,6 +27135,8 @@ with pkgs;
 
   upower = callPackage ../os-specific/linux/upower { };
 
+  upscayl = callPackage ../applications/video/upscayl { };
+
   usbguard = callPackage ../os-specific/linux/usbguard { };
 
   usbrelay = callPackage ../os-specific/linux/usbrelay { };
