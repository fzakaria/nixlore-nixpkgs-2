From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopass-jsonapi: Use the same gopass' wrapper dependencies
Date: Thu, 23 Mar 2023 09:56:21 +0000
Message-ID: <222694.patch.0fd8c4fc72b6@nixpkgs.nixlore.dev>
In-Reply-To: <222694@nixpkgs.nixlore.dev>
References: <222694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222694/commits/0fd8c4fc72b6910092e3fc123d985d755cccbfe9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 3 +++
 pkgs/tools/security/gopass/jsonapi.nix | 9 ++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 7f7a18534734..30cc99a05925 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -53,6 +53,9 @@ buildGoModule rec {
       --prefix PATH : "${wrapperPath}" \
       --set GOPASS_NO_REMINDER true
   '';
+  passthru = {
+    inherit wrapperPath;
+  };
 
   meta = with lib; {
     description = "The slightly more awesome Standard Unix Password Manager for Teams. Written in Go";
diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
index f77c54530116..febe9abf0ea7 100644
--- a/pkgs/tools/security/gopass/jsonapi.nix
+++ b/pkgs/tools/security/gopass/jsonapi.nix
@@ -1,7 +1,9 @@
 { lib
+, makeWrapper
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, gopass
 }:
 
 buildGoModule rec {
@@ -19,12 +21,17 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
 
   ldflags = [
     "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}"
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/gopass-jsonapi \
+      --prefix PATH : "${gopass.wrapperPath}"
+  '';
+
   meta = with lib; {
     description = "Enables communication with gopass via JSON messages";
     homepage = "https://www.gopass.pw/";
