From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xe-guest-utilities: remove references to /bin/sh
Date: Thu, 22 Dec 2022 09:38:28 +0000
Message-ID: <207219.patch.61184e7ecc3a@nixpkgs.nixlore.dev>
In-Reply-To: <207219@nixpkgs.nixlore.dev>
References: <207219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207219/commits/61184e7ecc3a7d654e20ee204397d2dd0d2fd10a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/xe-guest-utilities/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
index 3c2b170be2d9..e78b36c9f84f 100644
--- a/pkgs/tools/virtualization/xe-guest-utilities/default.nix
+++ b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, runtimeShell
 }:
 
 buildGoModule rec {
@@ -16,6 +17,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-zhpDvo8iujE426/gxJY+Pqfv99vLNKHqyMQbbXIKodY=";
 
+  postPatch = ''
+    substituteInPlace mk/xen-vcpu-hotplug.rules \
+      --replace "/bin/sh" "${runtimeShell}"
+  '';
+
   buildPhase = ''
     runHook preBuild
 
