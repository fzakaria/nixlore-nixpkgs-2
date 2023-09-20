From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] nix-required-mounts: expose the VM test in passthru
Date: Wed, 20 Sep 2023 04:16:29 +0000
Message-ID: <256230.patch.3d84ab0b0977@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/3d84ab0b09773f0a4edef19897ce81e46508fac9
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-required-mounts/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index 58db69487a03..dbb35356b7af 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -16,6 +16,7 @@
 , formats
 , lib
 , nix
+, nixosTests
 , python3Packages
 , makeWrapper
 , runCommand
@@ -38,6 +39,9 @@ runCommand pname
   ];
   passthru = {
     inherit allowedPatterns;
+    tests = {
+      inherit (nixosTests) nix-required-mounts;
+    };
   };
   meta.mainProgram = pname;
 } ''
