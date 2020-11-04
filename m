From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: add patch for CVE-2020-28049
Date: Wed, 04 Nov 2020 12:39:07 +0000
Message-ID: <102760.patch.faf436ea7915@nixpkgs.nixlore.dev>
In-Reply-To: <102760@nixpkgs.nixlore.dev>
References: <102760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102760/commits/faf436ea7915672835fce7a6b99576f491595d15
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Local privilege escalation due to race condition in creation of the Xauthority file.

Fixes: CVE-2020-28049
---
 pkgs/applications/display-managers/sddm/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 3ebeaa6262b7..f5549cb28e0f 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, fetchFromGitHub
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch
 , cmake, extra-cmake-modules, pkgconfig, libxcb, libpthreadstubs
 , libXdmcp, libXau, qtbase, qtdeclarative, qtquickcontrols2, qttools, pam, systemd
 }:
@@ -19,6 +19,11 @@ in mkDerivation {
 
   patches = [
     ./sddm-ignore-config-mtime.patch
+    (fetchpatch {
+      name = "CVE-2020-28049.patch";
+      url = "https://github.com/sddm/sddm/commit/be202f533ab98a684c6a007e8d5b4357846bc222.patch";
+      sha256 = "119zqfldaqs4066wifn64n1xmhv1qd2acd9hcshw9hyl2j84pz8h";
+    })
   ];
 
   postPatch =
