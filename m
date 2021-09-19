From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/lock-kernel-modules: use `udevadm settle`"
Date: Sun, 19 Sep 2021 05:13:12 +0000
Message-ID: <138473.c922416692@nixpkgs.nixlore.dev>
In-Reply-To: <138473@nixpkgs.nixlore.dev>
References: <138473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138473#issuecomment-922416692
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj workin wariant:
```diff
diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index 3c4cc69e0e3..e7aa8581e46 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -36,10 +36,11 @@ with lib;
       wantedBy = [ config.systemd.defaultUnit ];

       before = [ config.systemd.defaultUnit ];
-      after =
-        [ "firewall.service"
-          "systemd-modules-load.service"
-        ];
+      after = [
+        "network.target"
+        "firewall.service"
+        "systemd-modules-load.service"
+      ];

       unitConfig.ConditionPathIsReadWrite = "/proc/sys/kernel";

```
Maybe it should be replaced with network-online.target
