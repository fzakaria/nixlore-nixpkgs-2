From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Sun, 22 Nov 2020 23:41:14 +0000
Message-ID: <104520.c731867114@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#issuecomment-731867114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, not sure I understand.

Please extend `nixos/tests/samba.nix` with a `wssd` configuration, so there's a working example in nixpkgs, that can be tested in an automated fashion.

Above example does not work, and `pkgs.samba4Minimal` doesn't even exist in nixpkgs, nor is there any described way on how to verify this, without booting a Windows machine and checking there. 

I tried extending the test, by adding a second server with wsdd running, and using `wsdd --discovery` on the client, hoping I could see the server, but it didn't work, even when disabling the firewall.

Maybe you can pick up from here, here's my diff:

```
diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
index 142269752b3..6aa43bc7a3f 100644
--- a/nixos/tests/samba.nix
+++ b/nixos/tests/samba.nix
@@ -5,34 +5,52 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
   meta.maintainers = [ pkgs.lib.maintainers.eelco ];
 
-  nodes =
-    { client =
-        { pkgs, ... }:
-        { fileSystems = pkgs.lib.mkVMOverride
-            { "/public" = {
-                fsType = "cifs";
-                device = "//server/public";
-                options = [ "guest" ];
-              };
-            };
+  nodes = {
+    client = { pkgs, ... }: {
+      fileSystems = pkgs.lib.mkVMOverride {
+        "/public" = {
+          fsType = "cifs";
+          device = "//server/public";
+          options = [ "guest" ];
         };
+      };
+      networking.firewall.allowedTCPPorts = [ 5357 ];
+      networking.firewall.allowedUDPPorts = [ 3702 ];
+      networking.firewall.enable = false;
+    };
 
-      server =
-        { ... }:
-        { services.samba.enable = true;
-          services.samba.shares.public =
-            { path = "/public";
-              "read only" = true;
-              browseable = "yes";
-              "guest ok" = "yes";
-              comment = "Public samba share.";
-            };
-          networking.firewall.allowedTCPPorts = [ 139 445 ];
-          networking.firewall.allowedUDPPorts = [ 137 138 ];
-        };
+    server = { ... }: {
+      services.samba.enable = true;
+      services.samba.shares.public = {
+        path = "/public";
+        "read only" = true;
+        browseable = "yes";
+        "guest ok" = "yes";
+        comment = "Public samba share.";
+      };
+      networking.firewall.allowedTCPPorts = [ 139 445 ];
+      networking.firewall.allowedUDPPorts = [ 137 138 ];
     };
 
-  # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found
+    server_wsdd = { ... }: {
+      services.samba = {
+        enable = true;
+        enableNmbd = true;
+        enableWinbindd = false;
+        nsswins = false;
+      };
+      services.samba-wsdd = {
+        enable = true;
+        interface = "eth0";
+        workgroup = "WORKGROUP";
+        hostname = "SERVER-WSDD";
+        extraOptions = [ "--verbose" ];
+      };
+      networking.firewall.allowedTCPPorts = [ 139 445 5357 ];
+      networking.firewall.allowedUDPPorts = [ 137 138 3702 ];
+      networking.firewall.enable = false;
+    };
+  };
 
   testScript =
     ''
@@ -43,5 +61,16 @@ import ./make-test-python.nix ({ pkgs, ... }:
       client.start()
       client.wait_for_unit("remote-fs.target")
       client.succeed("[[ $(cat /public/foo) = bar ]]")
+
+      server_wsdd.start()
+      server_wsdd.wait_for_unit("samba-wsdd")
+
+      client.succeed(
+          "systemd-run -u wsdd-discovery -- ${pkgs.wsdd}/bin/wsdd --verbose --discovery --preserve-case -l /run/wsdd.sock >&2"
+      )
+
+      client.wait_until_succeeds(
+          "echo list | ${pkgs.libressl.nc}/bin/nc -U /run/wsdd.sock | grep -i SERVER-WSDD"
+      )
     '';
 })
```
