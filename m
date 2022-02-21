From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] gstreamer: backport device discovery fix
Date: Mon, 21 Feb 2022 18:22:05 +0000
Message-ID: <161263.patch.59dd6b67b569@nixpkgs.nixlore.dev>
In-Reply-To: <161263@nixpkgs.nixlore.dev>
References: <161263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161263/commits/59dd6b67b5692fc523792a345bb3e3291e096622
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of recent changes[1][2] in gstdevicemonitor.c
that fix the device discovery failing entirely when one provider fails
(eg. if pulseaudio support is enabled but no daemon is running).

[1]: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/679
[2]: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/1189
---
 .../libraries/gstreamer/core/default.nix          | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 9cc1675de3ae..6e87b434cbae 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchurl
+, fetchpatch
 , meson
 , ninja
 , pkg-config
@@ -39,6 +40,20 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fix_pkgconfig_includedir.patch
+    # Fix device discovery failing without pulseaudio
+    # (Remove once version > 1.19.3)
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/679
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/41677a526b83bb2493087af1d93b50c297cf97cd.patch";
+      sha256 = "e5SCjRREIQ2Y1/SK8ywW/Q+ejxuWkJ7eMR4M0/wQCFs=";
+    })
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/1189
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/1912bcbcc42e8ee2c4948511619219f5722631d2.patch";
+      stripLen = 3;
+      extraPrefix = "";
+      sha256 = "a1EcW0phtXjjoC4PaHGrNB9+SVHSTq8bdQbpyspp/zM=";
+    })
   ];
 
   nativeBuildInputs = [
