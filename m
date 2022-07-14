From: "Shadaj Laddad" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: fix broken TPM support
Date: Thu, 14 Jul 2022 19:00:09 +0000
Message-ID: <181498.patch.3a6ee20a86cd@nixpkgs.nixlore.dev>
In-Reply-To: <181498@nixpkgs.nixlore.dev>
References: <181498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181498/commits/3a6ee20a86cdc6051624fa2b085c086fd3135f01
X-GitHub-Login: shadaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flag for enabling TPM1 support was changed, causing the TPM device to appear broken in Windows guests.
---
 pkgs/applications/virtualization/OVMF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 82d98274f8ae..32fb8cf908d8 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -36,7 +36,7 @@ edk2.mkDerivation projectDscPath {
     lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
     ++ lib.optionals csmSupport [ "-D CSM_ENABLE" "-D FD_SIZE_2MB" ]
     ++ lib.optionals httpSupport [ "-D NETWORK_HTTP_ENABLE=TRUE" "-D NETWORK_HTTP_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals tpmSupport [ "-D TPM_ENABLE" "-D TPM2_ENABLE" "-D TPM2_CONFIG_ENABLE"];
+    ++ lib.optionals tpmSupport [ "-D TPM1_ENABLE" "-D TPM2_ENABLE" "-D TPM2_CONFIG_ENABLE"];
 
   postPatch = lib.optionalString csmSupport ''
     cp ${seabios}/Csm16.bin OvmfPkg/Csm/Csm16/Csm16.bin
