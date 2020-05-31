From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwin: applying @tildearrow 's low latency patch
Date: Sun, 31 May 2020 00:30:38 +0000
Message-ID: <89234.patch.b7c7a05da4de@nixpkgs.nixlore.dev>
In-Reply-To: <89234@nixpkgs.nixlore.dev>
References: <89234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89234/commits/b7c7a05da4de37cb7897e91c6822eb558404382d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kwin/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
index c3e9e2b9c245..8036099d0462 100644
--- a/pkgs/desktops/plasma-5/kwin/default.nix
+++ b/pkgs/desktops/plasma-5/kwin/default.nix
@@ -11,7 +11,9 @@
   kcoreaddons, kcrash, kdeclarative, kdecoration, kglobalaccel, ki18n,
   kiconthemes, kidletime, kinit, kio, knewstuff, knotifications, kpackage,
   kscreenlocker, kservice, kwayland, kwidgetsaddons, kwindowsystem, kxmlgui,
-  plasma-framework, qtsensors, libcap, libdrm, mesa
+  plasma-framework, qtsensors, libcap, libdrm, mesa, fetchpatch,
+
+  lowLatencyPatch ? true
 }:
 
 # TODO (ttuegel): investigate qmlplugindump failure
@@ -35,7 +37,13 @@ mkDerivation {
   patches = [
     ./0001-follow-symlinks.patch
     ./0002-xwayland.patch
-  ];
+  ] ++ lib.optional lowLatencyPatch (fetchpatch {
+    # WARNING: we can't depend the url on the version as 5.17.5 gives 404
+    # so we must update  this url+hash on plasma version update as described in
+    # "https://github.com/tildearrow/kwin-lowlatency#patch-format (branch depending on the Plasma version)
+    url = "https://tildearrow.zapto.org/storage/kwin-lowlatency/kwin-lowlatency-5.17.0.patch";
+    hash = "sha256-bS0pDA6TJC+PHTMeeWs2jCZz24mL69PVKPhF897U66M=";
+  });
   CXXFLAGS = [
     ''-DNIXPKGS_XWAYLAND=\"${lib.getBin xwayland}/bin/Xwayland\"''
   ];
