From: "Thomas Nixon" <tom@tomn.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zoom-us: change wrapper name to fix IPC
Date: Wed, 25 May 2022 06:53:02 +0000
Message-ID: <174427.patch.742f1bdea645@nixpkgs.nixlore.dev>
In-Reply-To: <174427@nixpkgs.nixlore.dev>
References: <174427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174427/commits/742f1bdea64539ea15d05ef59f6a36306199edb6
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa585a07f65f4ee954758c67db6c75463a6f6560)
---
 .../networking/instant-messengers/zoom-us/default.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 4ac13d928a42..6f2c3171e1b0 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -125,7 +125,9 @@ stdenv.mkDerivation rec {
     done
 
     # ZoomLauncher sets LD_LIBRARY_PATH before execing zoom
-    wrapProgram $out/opt/zoom/zoom \
+    # IPC breaks if the executable name does not end in 'zoom'
+    mv $out/opt/zoom/zoom $out/opt/zoom/.zoom
+    makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
       --prefix LD_LIBRARY_PATH ":" ${libs}
 
     rm $out/bin/zoom
