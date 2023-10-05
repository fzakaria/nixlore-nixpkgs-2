From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.71.0 -> 0.72.0
Date: Thu, 05 Oct 2023 20:26:43 +0000
Message-ID: <259252.patch.91f7a2efa7fe@nixpkgs.nixlore.dev>
In-Reply-To: <259252@nixpkgs.nixlore.dev>
References: <259252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259252/commits/91f7a2efa7fec34900701e7fad4e49a1a9f3f180
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/outline/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
index d879bc589c3a..36dc670a1fcf 100644
--- a/pkgs/servers/web-apps/outline/default.nix
+++ b/pkgs/servers/web-apps/outline/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "outline";
-  version = "0.71.0";
+  version = "0.72.0";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${version}";
-    hash = "sha256-vwYq5b+cMYf/gnpCwLEpErYKqYw/RwcvyBjhp+5+bTY=";
+    hash = "sha256-Hcc/1+whRTl5ity4FgyDhNKhHED7EUU5jHUrFlmqC/k=";
   };
 
   nativeBuildInputs = [ makeWrapper yarn2nix-moretea.fixup_yarn_lock ];
@@ -25,11 +25,17 @@ stdenv.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-j9iaxXfMlG9dT6fvYgPQg6Y0QvCRiBU1peO0YgsGHOY=";
+    hash = "sha256-UBP7IwBpmrzmiGCmS3TFuhou6RzbBTYlPIfHY4D5cb8=";
   };
 
   configurePhase = ''
     export HOME=$(mktemp -d)/yarn_home
+
+    substituteInPlace server/migrations/20230815063834-migrate-emoji-in-document-title.js \
+      --replace "node " "${nodejs}/bin/node "
+
+    substituteInPlace server/migrations/20230827234031-migrate-emoji-in-revision-title.js \
+      --replace "node " "${nodejs}/bin/node "
   '';
 
   buildPhase = ''
