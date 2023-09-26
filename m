From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/64] deepin-screen-recorder: use a substituteInPlace candidate to patch
Date: Tue, 26 Sep 2023 06:14:39 +0000
Message-ID: <257400.patch.142e1406017b@nixpkgs.nixlore.dev>
In-Reply-To: <257400@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400/commits/142e1406017b15a50b003ab9e73e0857be565f19
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 .../desktops/deepin/apps/deepin-screen-recorder/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix b/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix
index 988a9fc615c5..a0f83e7eb438 100644
--- a/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix
@@ -39,7 +39,11 @@ stdenv.mkDerivation rec {
   patches = [ ./dont_use_libPath.diff ];
 
   postPatch = ''
-    find . -type f -regex ".*\\.\\(pro\\|service\\|desktop\\)" -exec sed -i -e "s|/usr/|$out/|g" {} \;
+    (
+      shopt -s globstar
+      substituteInPlace **/*.pro **/*.service **/*.desktop \
+        --replace "/usr/" "$out/"
+    )
   '';
 
   nativeBuildInputs = [
