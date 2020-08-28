From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_u?= =?utf-8?q?nsets_LD=5FLIBRARY=5FPATH?=
Date: Fri, 28 Aug 2020 07:26:37 +0000
Message-ID: <90201.c682373903@nixpkgs.nixlore.dev>
In-Reply-To: <90201@nixpkgs.nixlore.dev>
References: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-682373903
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > GNOME Wayland doesn't use the environment variables defined in /etc/profile, because it isn't launched from a shell (like GNOME Xorg is)
>
> @Cogitri while display managers doesn't setup the environment for the wayland sessions they launch, gnome-shell (through gnome-session) on wayland runs a login shell (using the user's $SHELL) on startup. On NixOS is the primary way the environment is setup on gnome wayland.
>
> In that vein it's worth mentioning the login shell might do different things than the X11 setup (which mostly just sources /etc/profile). Eg. if you're a ZSH user on Wayland the setup will include ~/.zshrc etc.

Exactly. My observation is the same. It seems that only `LD_LIBRARY_PATH` is an exception - mostly every other variable from `/etc/pamv.d/`, `/etc/set-environment`, `/etc/environment.d` are set, except this one and perhaps `TZDIR`.

I've also spent a few hours debugging why simple-scan & xsane didn't detect my network scanner unless launched from a terminal / my previous machine that used Xorg. Almost opened a bug report upstream.

For clarity's sake, @hedning's suggestion for removing the override means applying this patch:

```patch
diff --git i/nixos/modules/services/x11/desktop-managers/gnome3.nix w/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 69cf9832172..fe2489f5e16 100644
--- i/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ w/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -296,15 +296,9 @@ in
         capabilities = "cap_sys_nice=ep";
       };
 
-      systemd.user.services.gnome-shell-wayland = let
-        gnomeShellRT = with pkgs.gnome3; pkgs.runCommand "gnome-shell-rt" {} ''
-          mkdir -p $out/bin/
-          cp ${gnome-shell}/bin/gnome-shell $out/bin
-          sed -i "s@${gnome-shell}/bin/@${config.security.wrapperDir}/@" $out/bin/gnome-shell
-        '';
-      in {
+      systemd.user.services.gnome-shell-wayland = {
         # Note we need to clear ExecStart before overriding it
-        serviceConfig.ExecStart = ["" "${gnomeShellRT}/bin/gnome-shell"];
+        serviceConfig.ExecStart = ["" "${pkgs.gnome3.gnome-shell}/bin/gnome-shell"];
         # Do not use the default environment, it provides a broken PATH
         environment = mkForce {};
       };
```

So, we don't open a PR because we don't know to explain what's wrong with the wrapper right? I have an undeveloped suspicion that it's due to the way our wrappers are created? Could it be that e.g `LD_LIBRARY_PATH` are not inherited by this executable?

In the meantime, @hedning could you explain a bit better the motive for https://github.com/NixOS/nixpkgs/commit/927a6fdaad493044f2344cba73e6310d3450ca00 ? I mean, why does it need RT scheduling?
