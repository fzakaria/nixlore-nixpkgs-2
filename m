From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.licenses: make all licenses have `free` and `deprecated` attrs
Date: Thu, 22 Jul 2021 01:28:08 +0000
Message-ID: <131007.patch.4bf9558c5af1@nixpkgs.nixlore.dev>
In-Reply-To: <131007@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007/commits/4bf9558c5af1bd331a747754db08bbdd4e7a5741
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes them consistent which eases more complex operations on licenses such
as filtering etc.
---
 lib/licenses.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 55c6b81041c0..5f5cf3490cf7 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1,8 +1,10 @@
 { lib }:
 
 lib.mapAttrs (lname: lset: let
-  defaultLicense = {
+  defaultLicense = rec {
     shortName = lname;
+    free = true; # Most of our licenses are Free, explicitly declare unfree additions as such!
+    deprecated = false;
   };
 
   mkLicense = licenseDeclaration: let
