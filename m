From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update 0.15.nix
Date: Fri, 30 Oct 2020 04:35:24 +0000
Message-ID: <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/9e88b956bfbd628d56954481f6b55fd27e9743bc
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/0.15.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
index 235d36619c4d..2242f6db9af9 100644
--- a/pkgs/tools/security/step-ca/0.15.nix
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -5,8 +5,9 @@ let
   version = "0.15.5";
 in
 buildGoModule {
+  inherit vendorSha256;
+  inherit version;
   pname = "step-ca";
-  version = version;
 
   src = fetchFromGitHub {
     inherit sha256;
@@ -16,7 +17,6 @@ buildGoModule {
   };
 
   goPackagePath = "github.com/smallstep/certificates";
-  vendorSha256 = vendorSha256;
 
   buildPhase = ''
     runHook preBuild
