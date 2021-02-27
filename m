From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minidlna: add startupDelay option
Date: Sat, 27 Feb 2021 18:35:01 +0000
Message-ID: <114581.patch.c0c8f1901723@nixpkgs.nixlore.dev>
In-Reply-To: <114581@nixpkgs.nixlore.dev>
References: <114581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114581/commits/c0c8f1901723fd9f5d7c21fb2b4146819acfe479
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/minidlna.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index c580ba47dad3..aae09b78686d 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -145,6 +145,17 @@ in
         to the current service already provided.
       '';
     };
+
+    services.minidlna.startupDelay = mkOption {
+      type = types.int;
+      default = 0;
+      description =
+        ''
+          Time to wait before starting miniDLNA service (in seconds).
+          A delay is required when mediaDirs include a network path and
+          that path requires more time to get mounted.
+       '';
+    };
   };
 
   ###### implementation
@@ -176,7 +187,8 @@ in
       { description = "MiniDLNA Server";
 
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        after = [ "network.target" "local-fs.target" "remote-fs.target" ];
+        preStart = "sleep ${toString cfg.startupDelay}s";
 
         serviceConfig =
           { User = "minidlna";
