From: "Ari Becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add vendorSha256
Date: Sat, 29 May 2021 09:21:29 +0000
Message-ID: <124860.patch.40e5cf488ff9@nixpkgs.nixlore.dev>
In-Reply-To: <124860@nixpkgs.nixlore.dev>
References: <124860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124860/commits/40e5cf488ff9de20b632ea02c370371ecb90d255
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/saml2aws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index afaf4f89ae2b..aaa89240173b 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
   };
 
   runVend = true;
-  vendorSha256 = lib.fakeSha256;
+  vendorSha256 = "06d2lsjniw1w4r6ccr48ylrggqw5k0hkd4m6ipspv7yai711wvga";
 
   doCheck = false;
 
@@ -21,7 +21,7 @@ buildGoModule rec {
   buildFlagsArray = ''
     -v
     -trimpath
-    -ldflags=-s -w -X main.Version=${version} -X main.commit=${src.sha256}
+    -ldflags=-s -w -X main.Version=${version}
   '';
 
   meta = with lib; {
