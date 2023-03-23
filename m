From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopass-jsonapi: Don't wrap with gopass
Date: Thu, 23 Mar 2023 09:56:20 +0000
Message-ID: <222694.patch.a80835a2b061@nixpkgs.nixlore.dev>
In-Reply-To: <222694@nixpkgs.nixlore.dev>
References: <222694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222694/commits/a80835a2b0618a635e10712f7036ef0223a16fd7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gopass-jsonapi uses gopass' Golang API now, no need for this wrapping.
---
 pkgs/tools/security/gopass/jsonapi.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
index 7ce9c4cc8709..f77c54530116 100644
--- a/pkgs/tools/security/gopass/jsonapi.nix
+++ b/pkgs/tools/security/gopass/jsonapi.nix
@@ -1,9 +1,7 @@
 { lib
-, makeWrapper
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
-, gopass
 }:
 
 buildGoModule rec {
@@ -21,17 +19,12 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
+  nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
     "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}"
   ];
 
-  postFixup = ''
-    wrapProgram $out/bin/gopass-jsonapi \
-      --prefix PATH : "${lib.makeBinPath [ gopass ]}"
-  '';
-
   meta = with lib; {
     description = "Enables communication with gopass via JSON messages";
     homepage = "https://www.gopass.pw/";
