From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: Add missing hook calls
Date: Fri, 09 Sep 2022 19:40:29 +0000
Message-ID: <190549.patch.b466eb2c1995@nixpkgs.nixlore.dev>
In-Reply-To: <190549@nixpkgs.nixlore.dev>
References: <190549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190549/commits/b466eb2c199529c8b69ff87337bdeab805dc9fb7
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installPhase was not calling the pre and post hooks.
---
 .../networking/instant-messengers/cinny-desktop/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
index d5d47cda3385..ee2b8814fa71 100644
--- a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation rec {
 
   unpackCmd = "dpkg-deb -x $curSrc source";
 
-  installPhase = "mv usr $out";
+  installPhase = ''
+    runHook preInstall
+    mv usr $out
+    runHook postInstall
+  '';
 
   meta = with lib; {
     description = "Yet another matrix client for desktop";
