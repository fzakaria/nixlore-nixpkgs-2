From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resilio: fix resilio configuration if sharedFolders list is empty
Date: Sun, 11 Dec 2022 13:48:59 +0000
Message-ID: <205633.patch.50140dd3c222@nixpkgs.nixlore.dev>
In-Reply-To: <205633@nixpkgs.nixlore.dev>
References: <205633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205633/commits/50140dd3c222901325893a2464ed73cb3d741e2f
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script to generate the resilio configuration was failing with this
error:

```
× resilio.service - Resilio Sync Service
     Loaded: loaded (/etc/systemd/system/resilio.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2022-12-11 13:44:27 CET; 56min ago
    Process: 7035 ExecStartPre=/nix/store/ph63ikmd1sid9pz2ss778yiip2l6zg3l-create-resilio-config/bin/create-resilio-config (code=exited, status=5)
         IP: 0B in, 0B out
        CPU: 51ms

Dec 11 13:44:27 xenon systemd[1]: Starting Resilio Sync Service...
Dec 11 13:44:27 xenon create-resilio-config[7043]: jq: error (at <stdin>:0): Cannot iterate over null (null)
Dec 11 13:44:27 xenon systemd[1]: resilio.service: Control process exited, code=exited, status=5/NOTINSTALLED
Dec 11 13:44:27 xenon systemd[1]: resilio.service: Failed with result 'exit-code'.
Dec 11 13:44:27 xenon systemd[1]: Failed to start Resilio Sync Service.
```

This commit fixes this jq error.

I am not sure why this only started failing recently, as it seems this jq script is older. But this fixes it nonetheless.
---
 nixos/modules/services/networking/resilio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/resilio.nix b/nixos/modules/services/networking/resilio.nix
index cc9495bf2383..ba479b9c19e1 100644
--- a/nixos/modules/services/networking/resilio.nix
+++ b/nixos/modules/services/networking/resilio.nix
@@ -54,7 +54,7 @@ let
 
   createConfig = pkgs.writeShellScriptBin "create-resilio-config" ''
     ${pkgs.jq}/bin/jq \
-      '.shared_folders |= map(.secret = $ARGS.named[.dir])' \
+      '.shared_folders |= if . == null then empty else map(.secret = $ARGS.named[.dir]) end' \
       ${
         lib.concatMapStringsSep " \\\n  "
         (entry: ''--arg '${entry.dir}' "$(cat '${entry.secretFile}')"'')
