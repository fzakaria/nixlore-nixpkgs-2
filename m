From: "dsx" <dsx@droidnest.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update 0.15.nix
Date: Fri, 30 Oct 2020 04:35:23 +0000
Message-ID: <102131.patch.be19b75641d7@nixpkgs.nixlore.dev>
In-Reply-To: <102131@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131/commits/be19b75641d7a9964ec939ffa2aa95f946c51de5
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/0.15.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
index 85cca70c4f6d..235d36619c4d 100644
--- a/pkgs/tools/security/step-ca/0.15.nix
+++ b/pkgs/tools/security/step-ca/0.15.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, buildGoPackage, fetchFromGitHub }:
 let
   sha256 = "01y4wi6j1frfpd6ndwrxw4sr9rwhj8m96mvp76rnszzwgvlydgd4";
   vendorSha256 = "1is4rvga3anmzqqd1bmdw3014lxrvnm19jrfpyvmdqh7pc7cm4i5";
@@ -9,10 +9,10 @@ buildGoModule {
   version = version;
 
   src = fetchFromGitHub {
+    inherit sha256;
     owner = "smallstep";
     repo = "certificates";
     rev = "v${version}";
-    sha256 = sha256;
   };
 
   goPackagePath = "github.com/smallstep/certificates";
@@ -20,7 +20,7 @@ buildGoModule {
 
   buildPhase = ''
     runHook preBuild
-    CGO_ENABLED=0 go build -v -o bin/step-ca -ldflags='-w -X "main.Version=${version}" -X "main.BuildTime=1969-12-31 00:00 UTC"' github.com/smallstep/certificates/cmd/step-ca
+    CGO_ENABLED=0 go build -v -o bin/step-ca -ldflags='-w -X "main.Version=${version}" -X "main.BuildTime=1969-12-31 23:59 UTC"' github.com/smallstep/certificates/cmd/step-ca
   '';
 
   installPhase = ''
