From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox: smartcardSupport: Use multi-slot module
Date: Tue, 31 May 2022 23:26:36 +0000
Message-ID: <175662.patch.34364c9f5f7d@nixpkgs.nixlore.dev>
In-Reply-To: <175662@nixpkgs.nixlore.dev>
References: <175662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175662/commits/34364c9f5f7de8091521c4bc88c53633b9bfd983
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onepin-opensc-pkcs11.so` only enables PIN1, but PIN2 is also required.
`opensc-pkcs11.so` enables all slots.

I can successfully use PIN1 and PIN2 in Smart-ID cards with this.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 6d93629e7188..755336de9357 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -137,7 +137,7 @@ let
             };
           } // lib.optionalAttrs smartcardSupport {
             SecurityDevices = {
-              "OpenSC PKCS#11 Module" = "onepin-opensc-pkcs11.so";
+              "OpenSC PKCS#11 Module" = "opensc-pkcs11.so";
             };
           }
         // extraPolicies;
