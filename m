From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 05 Mar 2022 11:43:36 +0000
Message-ID: <162063.c1059748528@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059748528
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fix:
```diff
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 926d9a95843..fd0684437db 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1219,7 +1219,7 @@ in
     boot.kernelParams = optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";

     services.logrotate.settings = {
-      "/ar/log/btmp" = mapAttrs (_: mkDefault) {
+      "/var/log/btmp" = mapAttrs (_: mkDefault) {
         frequency = "monthly";
         rotate = 1;
         create = "0660 root ${config.users.groups.utmp.name}";

```
