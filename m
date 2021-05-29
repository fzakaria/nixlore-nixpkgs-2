From: "Ari Becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saml2aws: 2.28.0 -> 2.30.0
Date: Sat, 29 May 2021 09:21:28 +0000
Message-ID: <124860.patch.fe6ce7d950c1@nixpkgs.nixlore.dev>
In-Reply-To: <124860@nixpkgs.nixlore.dev>
References: <124860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124860/commits/fe6ce7d950c1e49ff3cba7b819d9a489ee99fde6
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/saml2aws/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
index e2f1ab7cdb6c..afaf4f89ae2b 100644
--- a/pkgs/tools/security/saml2aws/default.nix
+++ b/pkgs/tools/security/saml2aws/default.nix
@@ -2,24 +2,26 @@
 
 buildGoModule rec {
   pname = "saml2aws";
-  version = "2.28.0";
+  version = "2.30.0";
 
   src = fetchFromGitHub {
     owner = "Versent";
     repo = "saml2aws";
     rev = "v${version}";
-    sha256 = "sha256-2t1MytLjAxhVVsWyMYcQZ9c+ox+X2OszG5mLAv8c7xE=";
+    sha256 = "0plwh7dswf756xy048dqycc2nlpnzk3d1s9m6ypgi77vydryzhj3";
   };
 
   runVend = true;
-  vendorSha256 = "sha256-8Kox01iyWhv/Fp7jHPeNXxc/K2TT1WPyWFieHZkqLho=";
+  vendorSha256 = lib.fakeSha256;
 
   doCheck = false;
 
   subPackages = [ "." "cmd/saml2aws" ];
 
   buildFlagsArray = ''
-    -ldflags=-X main.Version=${version}
+    -v
+    -trimpath
+    -ldflags=-s -w -X main.Version=${version} -X main.commit=${src.sha256}
   '';
 
   meta = with lib; {
