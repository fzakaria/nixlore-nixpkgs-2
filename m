From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 22 Apr 2022 03:09:53 +0000
Message-ID: <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
In-Reply-To: <169682@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682/commits/23e2ce2dadde36c810975350e5372f3be143555f
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/yubihsm-connector/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
index bfbf9254ce04..24371f8a983e 100644
--- a/pkgs/tools/security/yubihsm-connector/default.nix
+++ b/pkgs/tools/security/yubihsm-connector/default.nix
@@ -10,6 +10,7 @@ buildGoModule rec {
     rev = version;
     sha256 = "FQ64tSZN55QpXjMZITzlWOPTKSgnoCpkRngQUQHVavc=";
   };
+
   vendorSha256 = "kVBzdJk/1LvjdUtLqHAw9ZxDfCo3mBWVMYG/nQXpDrk=";
 
   patches = [
@@ -18,14 +19,14 @@ buildGoModule rec {
     ./lockfile-fix.patch
   ];
 
-  buildInputs = [
-    libusb1
-  ];
-
   nativeBuildInputs = [
     pkg-config
   ];
 
+  buildInputs = [
+    libusb1
+  ];
+
   preBuild = ''
     go generate
   '';
