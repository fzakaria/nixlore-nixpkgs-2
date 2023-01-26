From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paper-note: do not depend on libadwaita 1.2.1
Date: Thu, 26 Jan 2023 10:55:10 +0000
Message-ID: <212759.patch.ae4fd442284c@nixpkgs.nixlore.dev>
In-Reply-To: <212759@nixpkgs.nixlore.dev>
References: <212759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212759/commits/ae4fd442284c2b047f6bf4e73e7f9cea60f63de4
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paper-note/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index 1c49499e8034..e400c88df5dd 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -44,8 +44,9 @@ stdenv.mkDerivation rec {
     gtksourceview5
   ];
 
-  patchPhase = ''
-    sed -i 's/1.2.0/1.2.1/g' src/meson.build
+  postPatch = ''
+    substituteInPlace src/meson.build \
+      --replace "1.2.0" "${libadwaita.version}"
   '';
 
   postInstall = ''
