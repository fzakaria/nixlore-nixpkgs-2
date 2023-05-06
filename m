From: "Phie Ash" <yaoshiu@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: init at 3.0.0-preview19
Date: Sat, 06 May 2023 08:53:42 +0000
Message-ID: <230296.patch.28fda16c9686@nixpkgs.nixlore.dev>
In-Reply-To: <230296@nixpkgs.nixlore.dev>
References: <230296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230296/commits/28fda16c968678a90fc1003b7e814fb9bca8e3d2
X-GitHub-Login: yaoshiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 ++++
 pkgs/applications/audio/dopamine/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/audio/dopamine/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cab02069dcf3..1cb3210efd4b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17105,6 +17105,12 @@
     github = "yanganto";
     githubId = 10803111;
   };
+  yaoshiu = {
+    email = "yongyuanxihuanchenxi@gmail.com";
+    github = "yaoshiu";
+    githubId = 56054933;
+    name = "Phie Ash";
+  };
   yarny = {
     github = "Yarny0";
     githubId = 41838844;
diff --git a/pkgs/applications/audio/dopamine/default.nix b/pkgs/applications/audio/dopamine/default.nix
new file mode 100644
index 000000000000..55b62982db58
--- /dev/null
+++ b/pkgs/applications/audio/dopamine/default.nix
@@ -0,0 +1,34 @@
+{ appimageTools, lib, fetchurl }:
+
+let
+  pversion = "3.0.0-preview.19";
+in
+appimageTools.wrapType2 rec {
+  pname = "dopamine";
+  version = "3.0.0-preview19";
+
+  src = fetchurl {
+    url = "https://github.com/digimezzo/dopamine/releases/download/v${version}/Dopamine-${pversion}.AppImage";
+    sha256 = "sha256-TadvdoVOixTw2SglEuCFZvF0yfmu2TLmwOdB/odycbM=";
+  };
+
+  extraInstallCommands =
+    let contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+      cp -r ${contents}/usr/share/icons $out/share
+    '';
+
+  meta = with lib; {
+    description = "The audio player that keeps it simple";
+    homepage = "https://github.com/digimezzo/dopamine";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.yaoshiu ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82ecbc9e124c..9e9deb9ee07c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40266,4 +40266,6 @@ with pkgs;
   zf = callPackage ../tools/misc/zf { };
 
   isolate = callPackage ../tools/security/isolate { };
+
+  dopamine = callPackage ../applications/audio/dopamine { };
 }
