From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 17 Jul 2023 19:21:49 +0000
Message-ID: <236655.c1638735633@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1638735633
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This problem is actually because of how GDM handles `XAUTHORITY`
> 
> Look closely at the log output here:
> 
> ```
> Authorization required, but no authorization protocol specified
> qt.qpa.xcb: could not connect to display :0
> ```
> 
> Make sure to bind `$XAUTHORITY` (or `$HOME/.Xauthority`) into the sandbox as well.

@oxalica sorry for the late response again! it seems scrumplex was right about this being solution, as this diff solved the problem (this also didn't occur on wayland in the first place, forgot to test that :p)
```diff
diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index 7e968eaeae1..ae53525a49d 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -54,6 +54,9 @@ runCommandLocal "prismlauncher-${prismlauncherFinal.version}" {
         local_socket="/tmp/.X11-unix/X''${DISPLAY#?}"
         args+=(--ro-bind-try "$local_socket" "$local_socket")
     fi
+    if [ -n "$XAUTHORITY" ]; then
+        args+=(--ro-bind-try "$XAUTHORITY" "$XAUTHORITY")
+    fi
     if [[ "$WAYLAND_DISPLAY" = /* ]]; then
         args+=(--ro-bind-try "$WAYLAND_DISPLAY" "$WAYLAND_DISPLAY")
     elif [[ -n "$WAYLAND_DISPLAY" ]]; then
```

now that it launches, there do seem to be some issues with how themes are loaded - specifically adwaita in my case - and instances i've tested so far have failed to start. i have [this](https://mclo.gs/K6LF6oo) example on a 1.19.4 instance (should be reproducible with my packwiz modpack at [this](https://github.com/getchoo/modpack/commit/85d6e8e7b63cf2ef1810de5f4faee2f4c1f4a853) commit), and [this](https://mclo.gs/7d9qa3L) example on a vanilla 1.8.9 instance.

for my qt env vars, this is it:
```
❯ env | grep QT_
QT_PLUGIN_PATH=/home/seth/.nix-profile/lib/qt4/plugins:/home/seth/.nix-profile/lib/kde4/plugins:/home/seth/.nix-profile/lib/qt-5.15.9/plugins:/home/seth/.nix-profile/lib/qt-6/plugins:/etc/profiles/per-user/seth/lib/qt4/plugins:/etc/profiles/per-user/seth/lib/kde4/plugins:/etc/profiles/per-user/seth/lib/qt-5.15.9/plugins:/etc/profiles/per-user/seth/lib/qt-6/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt-5.15.9/plugins:/nix/var/nix/profiles/default/lib/qt-6/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins:/run/current-system/sw/lib/qt-5.15.9/plugins:/run/current-system/sw/lib/qt-6/plugins
QT_STYLE_OVERRIDE=adwaita
QT_QPA_PLATFORMTHEME=gnome
```
