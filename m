From: "M. Ian Graham" <games@miangraham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gstreamer: Enable sctp plugin
Date: Wed, 10 Feb 2021 08:14:56 +0000
Message-ID: <112626.patch.3a63dbbe45b2@nixpkgs.nixlore.dev>
In-Reply-To: <112626@nixpkgs.nixlore.dev>
References: <112626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112626/commits/3a63dbbe45b2159a85bb8b837e696fc568397685
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GStreamer (gst-plugins-bad) now directly vendors libusrsctp so no external dependency is
needed. As of 1.18 this just works if the -D flag is removed.

See: https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/blob/7cb583bb/NEWS#L1738
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 313a063cae89..93ec3941f109 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -237,7 +237,6 @@ in stdenv.mkDerivation rec {
     "-Dopenmpt=disabled" # `libopenmpt` not packaged in nixpkgs as of writing
     "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
     "-Dopensles=disabled" # not packaged in nixpkgs as of writing
-    "-Dsctp=disabled" # required `usrsctp` library not packaged in nixpkgs as of writing
     "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
     "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
     "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
