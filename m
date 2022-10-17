From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ostree: Do not depend on GTK
Date: Mon, 17 Oct 2022 04:26:26 +0000
Message-ID: <196351.patch.7d254361827a@nixpkgs.nixlore.dev>
In-Reply-To: <196351@nixpkgs.nixlore.dev>
References: <196351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196351/commits/7d254361827af3181e3f7c090f83a8435b975d3b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapGAppsHook` was introduced in https://github.com/NixOS/nixpkgs/commit/a350ad306aa8ee0a9d4fc28c533cad4e4c5493f5
to ensure `glib-networking` is picked up into `GIO_EXTRA_MODULES` environment variable.
But for that `wrapGAppsNoGuiHook` is sufficient, so let’s switch to that.
---
 pkgs/tools/misc/ostree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ostree/default.nix b/pkgs/tools/misc/ostree/default.nix
index 6d1ca41e937b..3ef92d895a06 100644
--- a/pkgs/tools/misc/ostree/default.nix
+++ b/pkgs/tools/misc/ostree/default.nix
@@ -15,7 +15,7 @@
 , e2fsprogs
 , libsoup
 , glib-networking
-, wrapGAppsHook
+, wrapGAppsNoGuiHook
 , gpgme
 , which
 , makeWrapper
@@ -82,7 +82,7 @@ in stdenv.mkDerivation rec {
     libxslt
     docbook-xsl-nons
     docbook_xml_dtd_42
-    wrapGAppsHook
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
