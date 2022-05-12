From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runc: fix CVE-2022-29162
Date: Thu, 12 May 2022 13:01:37 +0000
Message-ID: <172697.patch.d828170ab146@nixpkgs.nixlore.dev>
In-Reply-To: <172697@nixpkgs.nixlore.dev>
References: <172697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172697/commits/d828170ab14683774c321070a08e53ca0d870fd2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opencontainers/runc/security/advisories/GHSA-f3fp-gc8g-vw66

Fixes: CVE-2022-29162
---
 pkgs/applications/virtualization/runc/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/virtualization/runc/default.nix b/pkgs/applications/virtualization/runc/default.nix
index 79a21075f038..2141de011ac7 100644
--- a/pkgs/applications/virtualization/runc/default.nix
+++ b/pkgs/applications/virtualization/runc/default.nix
@@ -12,6 +12,7 @@
 , makeWrapper
 , procps
 , nixosTests
+, fetchpatch
 }:
 
 buildGoModule rec {
@@ -28,6 +29,15 @@ buildGoModule rec {
   vendorSha256 = null;
   outputs = [ "out" "man" ];
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/opencontainers/runc/security/advisories/GHSA-f3fp-gc8g-vw66
+      name = "CVE-2022-29162.patch";
+      url = "https://github.com/opencontainers/runc/commit/364ec0f1b4fa188ad96049c590ecb42fa70ea165.patch";
+      sha256 = "sha256-NXnM3XO+rMXIC57Gh9ovOxkfXCTsuv9MAXi2CajFurs=";
+    })
+  ];
+
   nativeBuildInputs = [ go-md2man installShellFiles makeWrapper pkg-config which ];
 
   buildInputs = [ libselinux libseccomp libapparmor ];
