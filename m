From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gdlauncher: init at 1.1.30
Date: Tue, 27 Jun 2023 01:02:31 +0000
Message-ID: <240023.patch.b4aeb2a6c76d@nixpkgs.nixlore.dev>
In-Reply-To: <240023@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023/commits/b4aeb2a6c76de312882e0816681c7befb6288d7b
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gdlauncher/default.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/games/gdlauncher/default.nix

diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
new file mode 100644
index 000000000000..7f2ff96832f8
--- /dev/null
+++ b/pkgs/games/gdlauncher/default.nix
@@ -0,0 +1,30 @@
+{ pkgs, lib, ... }:
+let
+  pname = "gdlauncher";
+  version = "1.1.30";
+  name = "${pname}-${version}";
+  src = pkgs.fetchurl {
+    url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v${version}/GDLauncher-linux-setup.AppImage";
+    hash = "sha256-4cXT3exhoMAK6gW3Cpx1L7cm9Xm0FK912gGcRyLYPwM=";
+  };
+
+  appimageContents = pkgs.appimageTools.extractType2 { inherit name src; };
+in
+pkgs.appimageTools.wrapType2 rec {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -Dm444 ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    cp -a ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "A simple, yet powerful Minecraft custom launcher with a strong focus on the user experience";
+    homepage = "https://gdlauncher.com/";
+    changelog = "https://github.com/gorilla-devs/GDLauncher/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ "PassiveLemon" ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
