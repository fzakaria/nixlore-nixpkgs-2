From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/clevis,nixos/clevis-luks-askpass: add tpm2 policy tools to initrd
Date: Sat, 12 Dec 2026 22:32:24 +0000
Message-ID: <601558.patch.df532f4e323c@nixpkgs.nixlore.dev>
In-Reply-To: <601558@nixpkgs.nixlore.dev>
References: <601558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601558/commits/df532f4e323cd1de15b63c88f8ebee90cfc0856e
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223224.W7ULfOh1VSxPmcZA83wug1UoIayU8vsBNMc4oPAByAQ@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/system/boot/clevis-luks-askpass.nix | 2 ++
 nixos/modules/system/boot/clevis.nix              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/clevis-luks-askpass.nix b/nixos/modules/system/boot/clevis-luks-askpass.nix
index cdc23f3bb9ac..5494788dad0b 100644
--- a/nixos/modules/system/boot/clevis-luks-askpass.nix
+++ b/nixos/modules/system/boot/clevis-luks-askpass.nix
@@ -60,6 +60,8 @@ in
         "${pkgs.tpm2-tools}/bin/tpm2_createprimary"
         "${pkgs.tpm2-tools}/bin/tpm2_flushcontext"
         "${pkgs.tpm2-tools}/bin/tpm2_load"
+        "${pkgs.tpm2-tools}/bin/tpm2_policypcr"
+        "${pkgs.tpm2-tools}/bin/tpm2_startauthsession"
         "${pkgs.tpm2-tools}/bin/tpm2_unseal"
       ];
 
diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index 7d7211488345..c36e015eb0e6 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -92,6 +92,8 @@ in
           "${pkgs.tpm2-tools}/bin/tpm2_createprimary"
           "${pkgs.tpm2-tools}/bin/tpm2_flushcontext"
           "${pkgs.tpm2-tools}/bin/tpm2_load"
+          "${pkgs.tpm2-tools}/bin/tpm2_policypcr"
+          "${pkgs.tpm2-tools}/bin/tpm2_startauthsession"
           "${pkgs.tpm2-tools}/bin/tpm2_unseal"
         ];
       };
