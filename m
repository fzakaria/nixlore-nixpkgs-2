From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gstreamer: Explain why makeWrapperAuto can't be used
Date: Fri, 05 Nov 2021 09:15:16 +0000
Message-ID: <144722.patch.7b6458b93d5e@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/7b6458b93d5e1ae0568d51c1740472e7e5737ffc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/core/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 041ca367c729..c83473424e5c 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -94,10 +94,9 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
-  # TODO: Replace this with some magic of makeWrapperAuto
-  wrapPrograms = [
-    "$dev/bin/*"
-  ];
+  # This can't be replaced with makeWrapperAuto, since wrapping needs to
+  # include paths in $NIX_PROFILES and that isn't yet supported in
+  # makeWrapperAuto.
   postInstall = ''
     for prog in "$dev/bin/"*; do
         # We can't use --suffix here due to quoting so we craft the export command by hand
