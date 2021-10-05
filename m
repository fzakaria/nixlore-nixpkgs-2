From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/79] nixos/containers-next: fix manual build
Date: Tue, 05 Oct 2021 19:47:44 +0000
Message-ID: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d09cddd6d02cc9af4581af334073548947f8f43a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers-next/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 32fe38b263af..ea1f1b9838c6 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -225,12 +225,12 @@ in {
             '';
           };
 
-          mountDaemonSocket = mkEnableOption "daemon-socket in the container";
+          mountDaemonSocket = mkEnableOption (lib.mdDoc "daemon-socket in the container");
 
           timeoutStartSec = mkOption {
             type = types.str;
             default = "90s";
-            description = ''
+            description = lib.mdDoc ''
               Timeout for the startup of the container. Corresponds to `DefaultTimeoutStartSec`
               of {manpage}`systemd.system(5)`.
             '';
