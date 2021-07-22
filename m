From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosign: add the sget client to the package
Date: Thu, 22 Jul 2021 17:44:13 +0000
Message-ID: <131120.patch.da58fe1b2c1f@nixpkgs.nixlore.dev>
In-Reply-To: <131120@nixpkgs.nixlore.dev>
References: <131120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131120/commits/da58fe1b2c1f0f5ffa05627fe824ad1d226ab7a2
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Cosign v0.5.0 a client is available to securely fetch blobs from
registries [0].

[0] https://github.com/sigstore/cosign/commit/eab1d40249b840e09a03e75acf91bc45f6522461
---
 pkgs/tools/security/cosign/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
index bdc32570dfa7..36781679c20f 100644
--- a/pkgs/tools/security/cosign/default.nix
+++ b/pkgs/tools/security/cosign/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
 
   vendorSha256 = "0f3al6ds0kqyv2fapgdg9i38rfx6h169pmj6az0sfnkh2psq73ia";
 
-  subPackages = [ "cmd/cosign" ];
+  excludedPackages = "\\(copasetic\\)";
 
   preBuild = ''
     buildFlagsArray+=(${lib.optionalString pivKeySupport "-tags=pivkey"})
