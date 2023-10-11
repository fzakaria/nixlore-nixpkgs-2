From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Wed, 11 Oct 2023 06:53:27 +0000
Message-ID: <259891.r1670176221@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#pullrequestreview-1670176221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

applied

```diff
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index b2e348a218e9..d6a49fbc62d1 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -176,7 +176,7 @@ in
       (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
         "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
       (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
+        sinceRelease = 2305;
         from = [ "services" "xserver" "layout" ];
         to = [ "services" "xserver" "xkb" "layout" ];
       })
diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 0e160269304b..05efb09d9a2c 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -31,7 +31,7 @@ let
 
     nodes.machine.console.keyMap = mkOverride 900 layout;
     nodes.machine.services.xserver.desktopManager.xterm.enable = false;
-    nodes.machine.services.xserver.xkb.layout = mkOverride 900 layout;
+    nodes.machine.services.xserver.layout = mkOverride 900 layout;
     nodes.machine.imports = [ ./common/x11.nix extraConfig ];
 
     testScript = ''
```

and confirmed there was a warning

`trace: warning: The option 'services.xserver.layout' defined in 'makeTest parameters' has been renamed to 'services.xserver.xkb.layout'.`

The `sinceRelease = 2311` will only start to warn once 23.11 is released, this allows the change to be backported if wanted.

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
