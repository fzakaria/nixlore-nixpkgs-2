From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 06:38:21 +0000
Message-ID: <129081.patch.08ca5f9832ac@nixpkgs.nixlore.dev>
In-Reply-To: <129081@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081/commits/08ca5f9832ac61b3dcb5b21c7868a5ddcac1734c
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/librewolf-bin/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/librewolf-bin/default.nix

diff --git a/pkgs/applications/networking/browsers/librewolf-bin/default.nix b/pkgs/applications/networking/browsers/librewolf-bin/default.nix
new file mode 100644
index 000000000000..8b9841aa810e
--- /dev/null
+++ b/pkgs/applications/networking/browsers/librewolf-bin/default.nix
@@ -0,0 +1,41 @@
+{ appimageTools
+, makeDesktopItem
+, fetchurl
+, lib
+, gtk3
+, gsettings-desktop-schemas
+}:
+
+let
+  pname = "librewolf-bin";
+  version = "89.0.2-1";
+
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://gitlab.com/librewolf-community/browser/appimage/-/jobs/1374407522/artifacts/raw/LibreWolf-${version}.x86_64.AppImage";
+    sha256 = "sha256-4h1NBzKh3++JDaq4dup5mGrn973THMU0jbFPjC3dtDw=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit name src; };
+in
+  appimageTools.wrapType2 {
+    inherit name src;
+
+  profile = ''
+    export LC_ALL=C.UTF-8
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+    '';
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/librewolf
+    '';
+
+  meta = with lib; {
+    description = "A fork of Firefox, focused on privacy, security and freedom.";
+    homepage = "https://librewolf-community.gitlab.io/";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6961be94b87..af87fa507fc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2943,6 +2943,8 @@ in
 
   lite = callPackage ../applications/editors/lite { };
 
+  librewolf-bin = callPackage ../applications/networking/browsers/librewolf-bin { };
+
   loadwatch = callPackage ../tools/system/loadwatch { };
 
   loccount = callPackage ../development/tools/misc/loccount { };
