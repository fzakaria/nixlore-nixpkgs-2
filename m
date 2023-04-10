From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages.nix: expose arm-trusted-firmware
Date: Mon, 10 Apr 2023 03:21:44 +0000
Message-ID: <225537.patch.6deb86f61382@nixpkgs.nixlore.dev>
In-Reply-To: <225537@nixpkgs.nixlore.dev>
References: <225537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225537/commits/6deb86f6138265a715dd005c310ad33a2e2865ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit exposes

```
  arm-trusted-firmware = callPackage ../misc/arm-trusted-firmware { }
```

at the top level.  Without this it is impossible for downstream
users like [ownerboot](https://git.sr.ht/~amjoseph/ownerboot) to
override options like `unfreeIncludeHDCPBlob` and dependencies like
`openssl`.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20b0c0fe12b0..374aee27f24d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26148,7 +26148,8 @@ with pkgs;
     alsa-ucm-conf
     alsa-utils;
 
-  inherit (callPackage ../misc/arm-trusted-firmware {})
+  arm-trusted-firmware = callPackage ../misc/arm-trusted-firmware { };
+  inherit (arm-trusted-firmware)
     buildArmTrustedFirmware
     armTrustedFirmwareTools
     armTrustedFirmwareAllwinner
