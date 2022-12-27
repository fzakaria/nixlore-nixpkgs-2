From: "henkery" <jim@reupload.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunatask: init at version 1.6.4
Date: Tue, 27 Dec 2022 18:52:08 +0000
Message-ID: <207997.patch.36c8e5004689@nixpkgs.nixlore.dev>
In-Reply-To: <207997@nixpkgs.nixlore.dev>
References: <207997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207997/commits/36c8e5004689b7d7a89bfc5ebd662f6cd86f4c45
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lunatask/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/lunatask/default.nix

diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
new file mode 100644
index 000000000000..3d1340a05728
--- /dev/null
+++ b/pkgs/applications/misc/lunatask/default.nix
@@ -0,0 +1,38 @@
+{ lib, appimageTools, fetchurl }:
+
+let
+  version = "1.6.4";
+  pname = "lunatask";
+
+  src = fetchurl {
+    url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
+    sha256 = "sha256-rvjjzVgtDNryj7GO+ZfK92nZvWRnRPFoy9hEIGjviqQ=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+in appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/lunatask.desktop $out/share/applications/lunatask.desktop
+    install -m 444 -D ${appimageContents}/lunatask.png $out/share/icons/hicolor/0x0/apps/lunatask.png
+    substituteInPlace $out/share/applications/lunatask.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "An all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
+    longDescription = ''
+      Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
+    '';
+    homepage = "https://lunatask.app";
+    downloadPage = "https://lunatask.app/download";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ henkery ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4effc9ca5f02..646f7afe33dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8786,6 +8786,8 @@ with pkgs;
 
   ltwheelconf = callPackage ../applications/misc/ltwheelconf { };
 
+  lunatask = callPackage ../applications/misc/lunatask { };
+
   lvmsync = callPackage ../tools/backup/lvmsync { };
 
   kapp = callPackage ../tools/networking/kapp {};
