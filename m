From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earlyoom module: log stderr to journald
Date: Tue, 05 Oct 2021 11:15:22 +0000
Message-ID: <140604.patch.b4981eb8e18c@nixpkgs.nixlore.dev>
In-Reply-To: <140604@nixpkgs.nixlore.dev>
References: <140604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140604/commits/b4981eb8e18c5d96e59b94b8b8acb51509ec7ed6
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Default is to do the same as stdout which is > /dev/null)
---
 nixos/modules/services/system/earlyoom.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index e29bdbe264cc..452efc736439 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -106,6 +106,7 @@ in
       path = optional ecfg.enableNotifications pkgs.dbus;
       serviceConfig = {
         StandardOutput = "null";
+        StandardError = "journal";
         ExecStart = ''
           ${pkgs.earlyoom}/bin/earlyoom \
           -m ${toString ecfg.freeMemThreshold} \
