From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Tue, 07 Dec 2021 14:27:24 +0000
Message-ID: <147557.c987976043@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-987976043
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to adapt `nixosTests.vscodium.wayland` to use this, and it somehow dumps core D:

```patch
diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 43a0d61c856..f10effe2790 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -4,11 +4,17 @@ let
       imports = [ ./common/wayland-cage.nix ];
 
       services.cage.program = ''
-        ${pkgs.vscodium}/bin/codium \
-          --enable-features=UseOzonePlatform \
-          --ozone-platform=wayland
+        ${pkgs.vscodium}/bin/codium
       '';
 
+      environment.variables.NIXOS_OZONE = "y";
+
+      nixpkgs.overlays = [
+        (self: super: {
+          cage = super.cage.override { xwayland = null; };
+        })
+      ];
+
       fonts.fonts = with pkgs; [ dejavu_fonts ];
     };
     xorg = { pkgs, ... }: {
```

```
(finished: sending monitor command: screendump /build/tmpfgchet8s/ppm, in 0.01 seconds)
wayland # [   18.254489] systemd[1]: Created slice Slice /system/systemd-coredump.
wayland # [   18.261805] systemd[1]: Started Process Core Dump (PID 945/UID 0).
wayland # [   18.689134] systemd-coredump[946]: Process 927 (codium) of user 1000 dumped core.
wayland # [   18.732325] systemd[1]: systemd-coredump@0-945-0.service: Deactivated successfully.
wayland # [   18.849545] systemd-logind[657]: Session c1 logged out. Waiting for processes to exit.
wayland # [   18.865381] systemd[1]: cage-tty1.service: Deactivated successfully.
```

Any idea what could be going on here?
