From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: reload instead of restarting
Date: Thu, 06 Oct 2022 21:44:57 +0000
Message-ID: <194811.patch.836c0e84de93@nixpkgs.nixlore.dev>
In-Reply-To: <194811@nixpkgs.nixlore.dev>
References: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811/commits/836c0e84de93b49c18128ee1385a92866e1b395b
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When its configuration files change, reload systemd-networkd
(`networkctl reload`) instead of restarting it.

This fixes the following race condition with the current setup during
activation:
- systemd-networkd.service is stopped
- ⚠ someone calls `networkctl`, which immediately restarts networkd,
  which reconfigures itself using the *old* /etc
- the new /etc is set up
- systemd-networkd.service is started (doing nothing)
---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index cb60117f0eb8..9259828d2d63 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1950,7 +1950,7 @@ in
       systemd.services.systemd-networkd = {
         wantedBy = [ "multi-user.target" ];
         aliases = [ "dbus-org.freedesktop.network1.service" ];
-        restartTriggers = map (x: x.source) (attrValues unitFiles) ++ [
+        reloadTriggers = map (x: x.source) (attrValues unitFiles) ++ [
           config.environment.etc."systemd/networkd.conf".source
         ];
       };
