From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pulseaudio: Fix ExecStop
Date: Thu, 13 Aug 2020 22:28:37 +0000
Message-ID: <95374.patch.d0f5bee44248@nixpkgs.nixlore.dev>
In-Reply-To: <95374@nixpkgs.nixlore.dev>
References: <95374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95374/commits/d0f5bee442487e5cff93f4431ac1bbe9e05ab9f5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 408d0a9c33f2..2b0ca3ae27b4 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -312,6 +312,7 @@ in {
         serviceConfig = {
           Type = "notify";
           ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
+          ExecStop = "${binaryNoDaemon} --kill";
           Restart = "on-failure";
           RestartSec = "500ms";
         };
