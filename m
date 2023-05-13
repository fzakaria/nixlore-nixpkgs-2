From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-one-mono: init at v1.0.0
Date: Sat, 13 May 2023 17:00:57 +0000
Message-ID: <231704.patch.d29f7bb053a0@nixpkgs.nixlore.dev>
In-Reply-To: <231704@nixpkgs.nixlore.dev>
References: <231704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231704/commits/d29f7bb053a08666c8d2f02fde407b56946a7bf7
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/intel-one-mono/default.nix | 36 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/data/fonts/intel-one-mono/default.nix

diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
new file mode 100644
index 000000000000..6aa7ae00324b
--- /dev/null
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+let
+  version = "1.0.0";
+in
+stdenvNoCC.mkDerivation {
+  pname = "intel-one-mono";
+  inherit version;
+
+  src = fetchzip {
+    url ="https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
+    hash = "sha256-4XE4HS25TlwXzAh41WJS3d7T2U/qO3Hm4zlvMcgEnpU=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cd ttf
+    cp *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Intel One Mono font repository";
+    longDescription = ''
+      an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind.
+    '';
+    homepage = "https://github.com/intel/intel-one-mono";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73de6c8faa3f..b3ec5bb3fb6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28159,6 +28159,8 @@ with pkgs;
 
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
+  intel-one-mono = callPackage ../data/fonts/intel-one-mono { };
+
   la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
     inherit (plasma5Packages) breeze-icons;
     inherit (pantheon) elementary-icon-theme;
