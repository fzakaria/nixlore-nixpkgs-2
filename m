From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault: 1.12.5 -> 1.12.7
Date: Sat, 24 Jun 2023 11:37:54 +0000
Message-ID: <239571.patch.dad91543b1a8@nixpkgs.nixlore.dev>
In-Reply-To: <239571@nixpkgs.nixlore.dev>
References: <239571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239571/commits/dad91543b1a8b3af79ea278af39bef8bb04b2fe4
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-2121
Advisory: https://discuss.hashicorp.com/t/hcsec-2023-17-vault-s-kv-diff-viewer-allowed-html-injection/54814

Changelog:
https://github.com/hashicorp/vault/blob/v1.12.7/CHANGELOG.md
---
 pkgs/tools/security/vault/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 2d1ab6ea8e93..1f6c593535b0 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.12.5";
+  version = "1.12.7";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "sha256-r/Z5uyFX+vb4xWAruKOwvsHoB2AvDsboqxvfy7Ad4io=";
+    hash = "sha256-ojVtOr/4i1fHF3PDXW2cWk2JFAl2hXmA9EPaDT63ShU=";
   };
 
-  vendorHash = "sha256-K0cjGmCiBohyqmX9hPTc/FyOkiL/a4M0+BXO8RgwP9g=";
+  vendorHash = "sha256-Jtkh79a4vxSJMOc+n8+gFMBmLqhcArcTXIlWrhPLveQ=";
 
   subPackages = [ "." ];
 
