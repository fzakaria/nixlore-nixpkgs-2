From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] qemu-utils: remove qemu dependency
Date: Sun, 17 Jul 2022 19:25:27 +0000
Message-ID: <181877.patch.c6f977ecac0e@nixpkgs.nixlore.dev>
In-Reply-To: <181877@nixpkgs.nixlore.dev>
References: <181877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181877/commits/c6f977ecac0e8a3b8405e15addc54d13741f8a99
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu-utils was pulling qemu which is a 900MB dependency. By removing
reference to it (unneeded), we're saving space on our deployments.
qemu-utils is a dependency of cloud-utils

(cherry picked from commit a0153f4964c1c021f858ae7d5173cc4f5db23e41)
---
 pkgs/applications/virtualization/qemu/utils.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/utils.nix b/pkgs/applications/virtualization/qemu/utils.nix
index d9a88bf545b3..f4acf9a534c9 100644
--- a/pkgs/applications/virtualization/qemu/utils.nix
+++ b/pkgs/applications/virtualization/qemu/utils.nix
@@ -1,4 +1,4 @@
-{ stdenv, installShellFiles, qemu }:
+{ stdenv, installShellFiles, qemu, removeReferencesTo }:
 
 stdenv.mkDerivation rec {
   pname = "qemu-utils";
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
     cp "${qemu}/bin/qemu-img" "$out/bin/qemu-img"
     cp "${qemu}/bin/qemu-io"  "$out/bin/qemu-io"
     cp "${qemu}/bin/qemu-nbd" "$out/bin/qemu-nbd"
+    ${removeReferencesTo}/bin/remove-references-to -t ${qemu} $out/bin/*
 
     installManPage ${qemu}/share/man/man1/qemu-img.1.gz
     installManPage ${qemu}/share/man/man8/qemu-nbd.8.gz
