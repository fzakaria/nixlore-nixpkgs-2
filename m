From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strongswan: add patch for CVE-2022-40617
Date: Thu, 06 Oct 2022 23:52:07 +0000
Message-ID: <194836.patch.2f516fbf27d3@nixpkgs.nixlore.dev>
In-Reply-To: <194836@nixpkgs.nixlore.dev>
References: <194836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194836/commits/2f516fbf27d3670da84a31ba2278b3a7ac014174
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/strongswan/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
index 560457bdaa5d..a148db0ddaf6 100644
--- a/pkgs/tools/networking/strongswan/default.nix
+++ b/pkgs/tools/networking/strongswan/default.nix
@@ -8,6 +8,7 @@
 , enableNetworkManager ? false, networkmanager
 , darwin
 , nixosTests
+, fetchpatch
 }:
 
 # Note on curl support: If curl is built with gnutls as its backend, the
@@ -41,6 +42,11 @@ stdenv.mkDerivation rec {
     ./ext_auth-path.patch
     ./firewall_defaults.patch
     ./updown-path.patch
+    (fetchpatch {
+      name = "CVE-2022-40617.patch";
+      url = "https://download.strongswan.org/security/CVE-2022-40617/strongswan-5.1.0-5.9.7_cert_online_validate.patch";
+      sha256 = "sha256-xjKK1vsHmBLAnyXF5FTdb0LE6wPzSovLWcaApuox92s=";
+    })
   ];
 
   postPatch = optionalString stdenv.isLinux ''
