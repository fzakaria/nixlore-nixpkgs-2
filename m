From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernel/common-config: enable TPS68470 driver explicitly for old kernels
Date: Fri, 23 Jun 2023 07:36:06 +0000
Message-ID: <239310.patch.d4786b2a7cbe@nixpkgs.nixlore.dev>
In-Reply-To: <239310@nixpkgs.nixlore.dev>
References: <239310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239310/commits/d4786b2a7cbe4060dc5b8d87ad5680a5536b0ead
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0d0bddb61319..ff9f9079b15d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -106,6 +106,7 @@ let
       CHT_WC_PMIC_OPREGION             = whenAtLeast "5.10" yes;
       INTEL_SOC_PMIC_CHTDC_TI          = whenAtLeast "5.10" yes;
       CHT_DC_TI_PMIC_OPREGION          = whenAtLeast "5.10" yes;
+      MFD_TPS68470                     = whenBetween "5.10" "5.13" yes;
       TPS68470_PMIC_OPREGION           = whenAtLeast "5.10" yes;
     };
 
