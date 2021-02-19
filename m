From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_5_10: 5.10.15 -> 5.10.16, linux_5_11: init at 5.11
Date: Fri, 19 Feb 2021 02:16:20 +0000
Message-ID: <113194.c781766471@nixpkgs.nixlore.dev>
In-Reply-To: <113194@nixpkgs.nixlore.dev>
References: <113194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113194#issuecomment-781766471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, to cut this short:

```
GOT: # configuration written to .config
GOT: #
GOT: make[1]: Leaving directory '/build/linux-5.11/build'
GOT: make: Leaving directory '/build/linux-5.11'
warning: unused option: DEBUG_STACKOVERFLOW
error: unused option: DRM_AMD_DC_DCN3_0
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: unused option: KEXEC_FILE
warning: unused option: RCU_PERF_TEST
builder for '/nix/store/kxvnhl7nbzi2knmc5h7689yavlxbi8h5-linux-config-5.11.drv' failed with exit code 255
```

Can't find the flag in 5.11, so I applied the following patch locally

```patch
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c71fdc32735..6aff72111a3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -251,7 +251,8 @@ let
       # (stable) amdgpu support for bonaire and newer chipsets
       DRM_AMDGPU_CIK = whenAtLeast "4.9" yes;
       # amdgpu support for RX6000 series
-      DRM_AMD_DC_DCN3_0 = whenAtLeast "5.9.12" yes;
+      DRM_AMD_DC_DCN3_0 = whenBetween "5.9.12" "5.11" yes;
+      DRM_AMD_DC_DCN = whenAtLeast "5.11" yes;
       # Allow device firmware updates
       DRM_DP_AUX_CHARDEV = whenAtLeast "4.6" yes;
     } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {

```

It appears the option was generalized to `CONFIG_DRM_AMD_DC_DCN` in http://github.com/torvalds/linux/commit/20f2ffe504728612d7b0c34e4f8280e34251e704.
