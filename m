From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 18:39:42 +0000
Message-ID: <222236.c1481713633@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1481713633
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this incredibly useful change that made all my typography look awful. And has now wasted an hour+ of my time, with no end in sight.

All fonts look like this:

![Screenshot_20230323_143733](https://user-images.githubusercontent.com/1774125/227314981-916a0222-ca85-4c2d-bb4a-63f20752b63a.png)

The cursor on the KDE login screen looks like an awful square mess.

I made the following change to try and remediate with no success:

```diff
diff --git a/hosts/desktop/hardware-configuration.nix b/hosts/desktop/hardware-configuration.nix
index dfd0c6b..08d670d 100644
--- a/hosts/desktop/hardware-configuration.nix
+++ b/hosts/desktop/hardware-configuration.nix
@@ -38,7 +38,8 @@
 
   hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
   # high-resolution display
-  hardware.video.hidpi.enable = lib.mkDefault true;
+  services.xserver.dpi = 144;
+  fonts.optimizeForVeryHighDPI = lib.mkDefault true;
```

Am I missing anything?
