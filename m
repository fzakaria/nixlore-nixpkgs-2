From: "sandydoo" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Load default VapourSynth plugins
Date: Thu, 27 May 2021 18:46:59 +0000
Message-ID: <124689.patch.9d798d7def48@nixpkgs.nixlore.dev>
In-Reply-To: <124689@nixpkgs.nixlore.dev>
References: <124689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124689/commits/9d798d7def48b06e02b0f87a9dda5805bf8f859b
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vapoursynth/plugin-interface.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vapoursynth/plugin-interface.nix b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
index 55b2b03c893e..28ea2f6f798d 100644
--- a/pkgs/development/libraries/vapoursynth/plugin-interface.nix
+++ b/pkgs/development/libraries/vapoursynth/plugin-interface.nix
@@ -22,7 +22,7 @@ plugins: let
   pluginLoader = let
     source = writeText "vapoursynth-nix-plugins.c" ''
       void VSLoadPluginsNix(void (*load)(void *data, const char *path), void *data) {
-      ${lib.concatMapStringsSep "" (path: "load(data, \"${path}/lib/vapoursynth\");") deepPlugins}
+      ${lib.concatMapStringsSep "" (path: "load(data, \"${path}/lib/vapoursynth\");") ([ vapoursynth ] ++ deepPlugins)}
       }
     '';
   in
