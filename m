From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: actually run as deamon
Date: Fri, 28 Apr 2023 11:38:21 +0000
Message-ID: <228721.patch.ed01157da8fb@nixpkgs.nixlore.dev>
In-Reply-To: <228721@nixpkgs.nixlore.dev>
References: <228721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228721/commits/ed01157da8fb3a4f89fee7c88c2c928e59ecb2b4
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream service definition uses the (undocumented) --daemon
option, which causes the process to stay running and not exit
immediately.
---
 nixos/modules/services/hardware/auto-cpufreq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index df7c01ae54ef..fd2e03ef12f5 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -37,7 +37,7 @@ in {
 
         serviceConfig.ExecStart = [
           ""
-          "${lib.getExe pkgs.auto-cpufreq} --config ${cfgFile}"
+          "${lib.getExe pkgs.auto-cpufreq} --daemon --config ${cfgFile}"
         ];
       };
     };
