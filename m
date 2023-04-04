From: "Sebastian Schulze" <github.com@bascht.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfaview: 8.65.0 -> 8.67.1, change fetchUrl to the new /deb prefix
Date: Tue, 04 Apr 2023 09:01:01 +0000
Message-ID: <224618.patch.7836488226a7@nixpkgs.nixlore.dev>
In-Reply-To: <224618@nixpkgs.nixlore.dev>
References: <224618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224618/commits/7836488226a74e2cb1ccbbdc3f78d9f063c246de
X-GitHub-Login: bascht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download URL for the Debian package will move to it's own prefix
below linux/deb to make room for linux/rpm in a later stage. Picking
assets.alfaview.com since it is the stable host name for downloads.
---
 .../networking/instant-messengers/alfaview/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/alfaview/default.nix b/pkgs/applications/networking/instant-messengers/alfaview/default.nix
index 9a8062521fbe..a042276c217a 100644
--- a/pkgs/applications/networking/instant-messengers/alfaview/default.nix
+++ b/pkgs/applications/networking/instant-messengers/alfaview/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "alfaview";
-  version = "8.65.0";
+  version = "8.67.1";
 
   src = fetchurl {
-    url = "https://production-alfaview-assets.alfaview.com/stable/linux/${pname}_${version}.deb";
-    sha256 = "sha256-/1qYC2JCbgiR8fGL9R0mnRm8fY1DbAKhkjkDwEENWsA=";
+    url = "https://assets.alfaview.com/stable/linux/deb/${pname}_${version}.deb";
+    sha256 = "sha256-ms2mTmme+vaMa1uh9CDb4gxt2RCk9JSdHceYgmdc9kg=";
   };
 
   nativeBuildInputs = [
