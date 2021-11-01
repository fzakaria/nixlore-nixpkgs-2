From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: fixes for wayland
Date: Mon, 01 Nov 2021 21:47:29 +0000
Message-ID: <144158.patch.e363857b03a6@nixpkgs.nixlore.dev>
In-Reply-To: <144158@nixpkgs.nixlore.dev>
References: <144158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144158/commits/e363857b03a693e2a9308ca57fb88a7e813561ef
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slack has to be told to use pipewire and ozone.
Fixes screen sharing and opening links in firefox.
---
 .../networking/instant-messengers/slack/default.nix | 13 ++++++++-----
 .../networking/instant-messengers/slack/wrapper.sh  | 10 ++++++++++
 2 files changed, 18 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/applications/networking/instant-messengers/slack/wrapper.sh

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 4f876013903e..9ecb0fd75a3a 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , dpkg
 , undmg
-, makeWrapper
+, substituteAll
 , nodePackages
 , alsa-lib
 , at-spi2-atk
@@ -142,7 +142,7 @@ let
       gtk3 # needed for GSETTINGS_SCHEMAS_PATH
     ];
 
-    nativeBuildInputs = [ dpkg makeWrapper nodePackages.asar ];
+    nativeBuildInputs = [ dpkg nodePackages.asar ];
 
     dontUnpack = true;
     dontBuild = true;
@@ -168,9 +168,12 @@ let
 
       # Replace the broken bin/slack symlink with a startup wrapper
       rm $out/bin/slack
-      makeWrapper $out/lib/slack/slack $out/bin/slack \
-        --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
-        --prefix PATH : ${lib.makeBinPath [xdg-utils]}
+      NIX_DEBUG=1 substitute ${./wrapper.sh} $out/bin/slack \
+        --subst-var shell \
+        --subst-var GSETTINGS_SCHEMAS_PATH \
+        --subst-var out \
+        --subst-var-by xdg_utils ${lib.makeBinPath [xdg-utils]}
+      chmod +x $out/bin/slack
 
       # Fix the desktop link
       substituteInPlace $out/share/applications/slack.desktop \
diff --git a/pkgs/applications/networking/instant-messengers/slack/wrapper.sh b/pkgs/applications/networking/instant-messengers/slack/wrapper.sh
new file mode 100755
index 000000000000..cc54082e17b8
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/slack/wrapper.sh
@@ -0,0 +1,10 @@
+#! @shell@
+
+export XDG_DATA_DIRS=@GSETTINGS_SCHEMAS_PATH@${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
+export PATH=@xdg_utils@${PATH:+':'}$PATH
+
+if [ "${XDG_SESSION_TYPE}" == "wayland" ]; then
+    set -- --enable-features=UseOzonePlatform,WebRTCPipeWireCapturer --ozone-platform=wayland "$@"
+fi
+
+exec @out@/lib/slack/slack "$@"
