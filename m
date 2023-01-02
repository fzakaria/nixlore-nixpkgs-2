From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clickup: init at 2.0.23
Date: Mon, 02 Jan 2023 10:49:38 +0000
Message-ID: <208733.patch.b0bc2c7339c2@nixpkgs.nixlore.dev>
In-Reply-To: <208733@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733/commits/b0bc2c7339c2932ec0329dfb41832c79b24eca43
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/clickup/default.nix | 46 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/office/clickup/default.nix

diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
new file mode 100644
index 000000000000..7ca3821a4e99
--- /dev/null
+++ b/pkgs/applications/office/clickup/default.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv, appimageTools, fetchurl }:
+
+let
+  pname = "clickup";
+  name = "clickup-desktop";
+  version = "2.0.23";
+
+  plat = {
+    i386-linux = "i386";
+    x86_64-linux = "x86_64";
+  }.${stdenv.hostPlatform.system};
+
+  sha256 = {
+    i386-linux = "";
+    x86_64-linux = "JzTwbDekTWNPUCyYnUHgiXo7PQG/MGl1EiIlJbTaqXI=";
+  }.${stdenv.hostPlatform.system};
+
+  src = fetchurl {
+    url = "https://github.com/clickup/clickup-release/releases/download/v${version}/${name}-${version}-${plat}.AppImage";
+    inherit sha256;
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit name src;
+  };
+in
+  appimageTools.wrapType2 rec {
+    inherit name src;
+    
+    extraInstallCommands = ''
+        # ls ${appimageContents}
+        install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
+        substituteInPlace $out/share/applications/${name}.desktop \
+          --replace 'Exec=AppRun' 'Exec=${name}'
+        cp -r ${appimageContents}/usr/share/icons $out/share
+      '';
+
+    meta = with lib; {
+      description = "An all-in-one project management platform";
+      longDescription = "ClickUp is an all-in-one project management platform that eliminates the need of using more than one tool for your organization’s workflow. Its features include Kanban boards, recurring tasks, task time tracking, MarkDown support, Gantt charts, Scrum boards, calendar management etc.";
+      homepage = "https://clickup.com/";
+      license = licenses.unfree;
+      maintainers = with maintainers; [ totoroot ];
+      platforms = [ "x86_64-linux" "i386-linux" ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 967dcde1c9a5..56be3f8bc366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3879,6 +3879,8 @@ with pkgs;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
 
+  clickup = callPackage ../applications/office/clickup { };
+
   clog-cli = callPackage ../development/tools/clog-cli { };
 
   cloud-init = python3.pkgs.callPackage ../tools/virtualization/cloud-init { inherit systemd; };
