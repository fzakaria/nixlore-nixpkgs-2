From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] baresip: improve error output of installCheckPhase
Date: Sun, 13 Dec 2026 12:56:53 +0000
Message-ID: <601841.patch.bdcd135513a8@nixpkgs.nixlore.dev>
In-Reply-To: <601841@nixpkgs.nixlore.dev>
References: <601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601841/commits/bdcd135513a8c0a31427f37ba3d1f849f1f31db6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this tells us what's actually missing if the
installCheckPhase fails:
```
> Running phase: installCheckPhase
> Missing Baresip module: ebuacip
> Missing Baresip module: g726
> Missing Baresip module: multicast
```

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id4abeb04836b16ed661f373e21418f686a6a6964
---
 pkgs/by-name/ba/baresip/package.nix | 144 +++++++++++++++-------------
 1 file changed, 80 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 9cb6efdbc847..ddb206cbde3a 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -119,70 +119,86 @@ stdenv.mkDerivation (finalAttrs: {
 
   # CMake feature detection is prone to breakage between upgrades:
   # spot-check that the optional modules we care about were compiled
-  installCheckPhase = ''
-    runHook preInstallCheck
-    ${lib.concatMapStringsSep "\n" (m: "test -x $out/lib/baresip/modules/${m}.so") [
-      "account"
-      "alsa"
-      "aubridge"
-      "auconv"
-      "aufile"
-      "auresamp"
-      "ausine"
-      "avcodec"
-      "avfilter"
-      "avformat"
-      "cons"
-      "contact"
-      "ctrl_dbus"
-      "ctrl_tcp"
-      "debug_cmd"
-      "dtls_srtp"
-      "echo"
-      "evdev"
-      "fakevideo"
-      "g711"
-      "g722"
-      "gst"
-      "gtk"
-      "httpd"
-      "httpreq"
-      "ice"
-      "l16"
-      "menu"
-      "mixausrc"
-      "mixminus"
-      "mwi"
-      "natpmp"
-      "netroam"
-      "pcp"
-      "pipewire"
-      "plc"
-      "portaudio"
-      "presence"
-      "rtcpsummary"
-      "sdl"
-      "selfview"
-      "serreg"
-      "snapshot"
-      "sndfile"
-      "srtp"
-      "stdio"
-      "stun"
-      "swscale"
-      "syslog"
-      "turn"
-      "uuid"
-      "v4l2"
-      "vidbridge"
-      "vidinfo"
-      "vp8"
-      "vp9"
-      "vumeter"
-      "x11"
-    ]}
-    runHook postInstallCheck
-  '';
+  installCheckPhase =
+    let
+      expectedModules = [
+        "account"
+        "alsa"
+        "aubridge"
+        "auconv"
+        "aufile"
+        "auresamp"
+        "ausine"
+        "avcodec"
+        "avfilter"
+        "avformat"
+        "cons"
+        "contact"
+        "ctrl_dbus"
+        "ctrl_tcp"
+        "debug_cmd"
+        "dtls_srtp"
+        "echo"
+        "evdev"
+        "fakevideo"
+        "g711"
+        "g722"
+        "gst"
+        "gtk"
+        "httpd"
+        "httpreq"
+        "ice"
+        "l16"
+        "menu"
+        "mixausrc"
+        "mixminus"
+        "mwi"
+        "natpmp"
+        "netroam"
+        "pcp"
+        "pipewire"
+        "plc"
+        "portaudio"
+        "presence"
+        "rtcpsummary"
+        "sdl"
+        "selfview"
+        "serreg"
+        "snapshot"
+        "sndfile"
+        "srtp"
+        "stdio"
+        "stun"
+        "swscale"
+        "syslog"
+        "turn"
+        "uuid"
+        "v4l2"
+        "vidbridge"
+        "vidinfo"
+        "vp8"
+        "vp9"
+        "vumeter"
+        "x11"
+      ];
+    in
+    ''
+      runHook preInstallCheck
+
+      missing=0
+      for module in ${lib.escapeShellArgs expectedModules}; do
+        if [[ ! -f "$out/lib/baresip/modules/$module.so" ]]; then
+          echo "Missing Baresip module: $module" >&2
+          missing=1
+        fi
+      done
+
+      if (( missing )); then
+        exit 1
+      fi
+
+      runHook postInstallCheck
+    '';
 
   meta = {
     description = "Modular SIP User-Agent with audio and video support";
