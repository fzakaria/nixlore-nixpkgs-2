From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Be able to set user
Date: Tue, 07 Jun 2022 09:24:12 +0000
Message-ID: <176685.patch.e0133b5e4e82@nixpkgs.nixlore.dev>
In-Reply-To: <176685@nixpkgs.nixlore.dev>
References: <176685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176685/commits/e0133b5e4e82d930627bc92105c08b83d06127eb
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/github-runner/service.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index ce11c884508b..58af0ef2d05d 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -43,7 +43,7 @@ with lib;
     config.nix.package
   ] ++ cfg.extraPackages;
 
-  serviceConfig = rec {
+  serviceConfig = (rec {
     ExecStart = "${cfg.package}/bin/runsvc.sh";
 
     # Does the following, sequentially:
@@ -160,9 +160,6 @@ with lib;
       "${stateDir}/${currentConfigTokenFilename}"
     ];
 
-    # By default, use a dynamically allocated user
-    DynamicUser = true;
-
     KillMode = "process";
     KillSignal = "SIGTERM";
 
@@ -207,5 +204,7 @@ with lib;
     PrivateNetwork = false;
     # Cannot be true due to Node
     MemoryDenyWriteExecute = false;
-  };
+  }) // (
+    if cfg.user == null then { DynamicUser = true; } else { User = cfg.user; }
+  );
 }
