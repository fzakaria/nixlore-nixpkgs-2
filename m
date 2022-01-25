From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rng-tools: fix missing opensc reference
Date: Tue, 25 Jan 2022 16:27:16 +0000
Message-ID: <156730.patch.544bd81969fe@nixpkgs.nixlore.dev>
In-Reply-To: <156730@nixpkgs.nixlore.dev>
References: <156730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156730/commits/544bd81969fee2564a2defa4d723b6d5731a0e6a
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, rngd prints the error message "PKCS11 Engine /usr/lib64/opensc-pkcs11.so Error: No such file or directory".
I didn't test if this actually works, since I don't have a compatible smartcard. But running rngd does not print the error message anymore.
---
 pkgs/tools/security/rng-tools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
index 76aea2bbd514..c5179ffaabfd 100644
--- a/pkgs/tools/security/rng-tools/default.nix
+++ b/pkgs/tools/security/rng-tools/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     ${optionalString withPkcs11 ''
+      substituteInPlace configure.ac \
+        --replace '/usr/lib/opensc-pkcs11.so' '${opensc}/lib/opensc-pkcs11.so' \
+        --replace '/usr/lib64/opensc-pkcs11.so' '${opensc}/lib/opensc-pkcs11.so'
+
       substituteInPlace rngd.c \
         --replace /usr/lib64/opensc-pkcs11.so ${opensc}/lib/opensc-pkcs11.so
     ''}
