From: "Juan Pablo Ruiz" <juanpablo.ruiz@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add extraPatches arg
Date: Thu, 22 Dec 2022 14:03:29 +0000
Message-ID: <207254.patch.374ae8ab6212@nixpkgs.nixlore.dev>
In-Reply-To: <207254@nixpkgs.nixlore.dev>
References: <207254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207254/commits/374ae8ab62127262b70ff43f86ed6af8406508c0
X-GitHub-Login: ruizjuanpablo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extraPatches allows us to configure patches for qemu from an
external overlay.

Signed-off-by: Juan Pablo Ruiz <juanpablo.ruiz@tii.ae>
---
 pkgs/applications/virtualization/qemu/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index e0c29518a729..6a4aaa5ffdda 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -32,6 +32,7 @@
                     then (lib.optional stdenv.isx86_64 "i386-softmmu"
                           ++ ["${stdenv.hostPlatform.qemuArch}-softmmu"])
                     else null)
+, extraPatches ? [ ]
 , nixosTestRunner ? false
 , doCheck ? false
 , qemu  # for passthru.tests
@@ -112,7 +113,8 @@ stdenv.mkDerivation rec {
       revert = true;
     })
   ]
-  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
+  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
+  ++ extraPatches;
 
   postPatch = ''
     # Otherwise tries to ensure /var/run exists.
