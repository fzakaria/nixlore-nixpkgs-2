From: "BenediktSeidl" <BenediktSeidl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Wed, 05 Oct 2022 20:55:53 +0000
Message-ID: <194578.c1268965958@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1268965958
X-GitHub-Login: BenediktSeidl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is, that the plugin folder is cleared. At least i got it somehow working with the following hackish diff (which breaks the nixos plugin system for obs, it's only for demonstration!)

```diff
index 5303991f1fb..6db7c5239e7 100644
--- a/pkgs/applications/video/obs-studio/wrapper.nix
+++ b/pkgs/applications/video/obs-studio/wrapper.nix
@@ -22,16 +22,16 @@ symlinkJoin {
       wrapCommandLine = [
           "wrapProgram"
           "$out/bin/obs"
-          ''--set OBS_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
-          ''--set OBS_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
+          ''--set OBS_PLUGINS_PATH "${obs-studio}/lib/obs-plugins"''
+          ''--set OBS_PLUGINS_DATA_PATH "${obs-studio}/share/obs/obs-plugins"''
         ] ++ pluginArguments;
     in ''
     ${concatStringsSep " " wrapCommandLine}
 
     # Remove unused obs-plugins dir to not cause confusion
-    rm -r $out/share/obs/obs-plugins
+    # rm -r $out/share/obs/obs-plugins
     # Leave some breadcrumbs
-    echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
+    # echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
   '';
 
   inherit (obs-studio) meta;
```

Please also note that with obs version 28, there is no need for the external websocket plugin. i did not manage to build version 5.0.2 of it, but it's also not needed, because it is now included in obs (see https://github.com/obsproject/obs-studio/releases/tag/28.0.0): 
> Added obs-websocket 5.0 as a first-party plugin [tt2468]

So i think `obs-studio-plugins.obs-websocket` should to be removed with/after the update to version 28 of obs.

Sadly my nixos skills are not good enough to really help, but i hope this information saves you some time.
