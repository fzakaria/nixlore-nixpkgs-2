From: "Rene Hollander" <mail@renehollander.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable KUNIT when building the Raspberry Pi kernel.
Date: Sat, 24 Jun 2023 20:12:02 +0000
Message-ID: <239633.patch.41460cf361b4@nixpkgs.nixlore.dev>
In-Reply-To: <239633@nixpkgs.nixlore.dev>
References: <239633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239633/commits/41460cf361b48e985256793ff5fb891415e501af
X-GitHub-Login: ReneHollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 1bea61975297..d07369bed976 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -23,6 +23,24 @@ lib.overrideDerivation (buildLinux (args // {
     "4" = "bcm2711_defconfig";
   }.${toString rpiVersion};
 
+  structuredExtraConfig = with lib.kernel; {
+    # The perl script to generate kernel options sets unspecified
+    # parameters to `m` if possible [1]. This results in the
+    # unspecified config option KUNIT [2] getting set to `m` which
+    # causes DRM_VC4_KUNIT_TEST [3] to get set to `y`.
+    #
+    # This vc4 unit test fails on boot due to a null pointer
+    # exception with the existing config. I'm not sure why, but in
+    # any case, the DRM_VC4_KUNIT_TEST config option itself states
+    # that it is only useful for kernel developers working on the
+    # vc4 driver.
+    #
+    # [1] https://github.com/NixOS/nixpkgs/blob/85bcb95aa83be667e562e781e9d186c57a07d757/pkgs/os-specific/linux/kernel/generate-config.pl#L1-L10
+    # [2] https://github.com/raspberrypi/linux/blob/1.20230405/lib/kunit/Kconfig#L5-L14
+    # [3] https://github.com/raspberrypi/linux/blob/bb63dc31e48948bc2649357758c7a152210109c4/drivers/gpu/drm/vc4/Kconfig#L38-L52
+    KUNIT = no;
+  };
+
   features = {
     efiBootStub = false;
   } // (args.features or {});
