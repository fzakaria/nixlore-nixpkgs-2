From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwin: apply @tildearrow's low latency patch
Date: Sun, 18 Oct 2020 23:19:44 +0000
Message-ID: <101041.patch.19ae343d6372@nixpkgs.nixlore.dev>
In-Reply-To: <101041@nixpkgs.nixlore.dev>
References: <101041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101041/commits/19ae343d6372cddfd27478ab626e6fca0b94fb86
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kwin/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
index 78b6909f046d..d4a9a2fe72a2 100644
--- a/pkgs/desktops/plasma-5/kwin/default.nix
+++ b/pkgs/desktops/plasma-5/kwin/default.nix
@@ -12,7 +12,9 @@
   kcoreaddons, kcrash, kdeclarative, kdecoration, kglobalaccel, ki18n,
   kiconthemes, kidletime, kinit, kio, knewstuff, knotifications, kpackage,
   kscreenlocker, kservice, kwayland, kwidgetsaddons, kwindowsystem, kxmlgui,
-  plasma-framework, libcap, libdrm, mesa
+  plasma-framework, libcap, libdrm, mesa,
+  
+  lowLatencyPatch ? true, fetchpatch ? null
 }:
 
 # TODO (ttuegel): investigate qmlplugindump failure
@@ -37,7 +39,13 @@ mkDerivation {
   patches = [
     ./0001-follow-symlinks.patch
     ./0002-xwayland.patch
-  ];
+  ]++ lib.optional lowLatencyPatch (fetchpatch {
+    # WARNING: we can't depend the url on the version 
+    # so we must update this url+hash on plasma version update as described in
+    # "https://github.com/tildearrow/kwin-lowlatency#patch-format (branch depending on the Plasma version)
+    url = "https://tildearrow.zapto.org/storage/kwin-lowlatency/kwin-lowlatency-5.18.5-3.patch";
+    hash = "sha256-YsCgQxWduEpzUVMme0D4QQAEdSRs1+tiLEiZQVNgE00=";
+  });
   CXXFLAGS = [
     ''-DNIXPKGS_XWAYLAND=\"${lib.getBin xwayland}/bin/Xwayland\"''
   ];
