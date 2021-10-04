From: "Balazs Lengyel" <balazs.lengyel@carboncloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepassxc: fix douple wrapping
Date: Mon, 04 Oct 2021 11:08:08 +0000
Message-ID: <140470.patch.0ec778611d3d@nixpkgs.nixlore.dev>
In-Reply-To: <140470@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470/commits/0ec778611d3d23b71625d80153db969d505233db
X-GitHub-Login: balazs-lengyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 527bae50b192..cc01de7f14f3 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -93,6 +93,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];
 
+  dontWrapGApps = true;
+
   buildInputs = [
     curl
     glibcLocales
@@ -116,7 +118,9 @@ stdenv.mkDerivation rec {
   ++ optional (stdenv.isDarwin && withKeePassTouchID)
     darwin.apple_sdk.frameworks.LocalAuthentication;
 
-  preFixup = optionalString stdenv.isDarwin ''
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '' + optionalString stdenv.isDarwin ''
     # Make it work without Qt in PATH.
     wrapQtApp $out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC
   '';
