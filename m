From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] davinci-resolve: fix missing version in meta
Date: Sun, 17 Sep 2023 03:04:11 +0000
Message-ID: <255577.patch.c63eb5c260bb@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577/commits/c63eb5c260bbc101e833f7a3a9ef1df72010bdc3
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/253232
---
 pkgs/applications/video/davinci-resolve/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index be940b0c3063..a74d7d2efd2c 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -179,7 +179,9 @@ let
   );
 in
 buildFHSEnv {
-  name = davinci.pname;
+  inherit (davinci) pname version;
+  name = null;
+
   targetPkgs = pkgs: with pkgs; [
     alsa-lib
     aprutil
