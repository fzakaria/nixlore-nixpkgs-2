From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run-scaled no longer works
Date: Sat, 08 May 2021 10:12:51 +0000
Message-ID: <122159.c835266821@nixpkgs.nixlore.dev>
In-Reply-To: <122159@nixpkgs.nixlore.dev>
References: <122159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122159#issuecomment-835266821
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be an `xpra` issue. The first (of several) issue is that it tries to call itself as a python module, but we've wrapped it!

This can be cleverly worked around by making the `xpra` executable a bash/python polyglot!

```diff
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 0dffdf7bbf7..d74b5a0c7bf 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -4,7 +4,8 @@
 , ffmpeg, x264, libvpx, libwebp, x265
 , libfakeXinerama
 , gst_all_1, pulseaudio, gobject-introspection
-, pam }:
+, pam
+, bash }:

 with lib;

@@ -100,6 +101,16 @@ in buildPythonApplication rec {
       --prefix PATH : ${lib.makeBinPath [ getopt xorgserver xauth which util-linux pulseaudio ]}
     )
   '';
+  postFixup = ''
+    mv $out/bin/xpra $out/bin/xpra.tmp
+    echo "#!${bash}/bin/bash" > $out/bin/xpra
+    echo "'''''':" >> $out/bin/xpra
+    cat $out/bin/xpra.tmp >> $out/bin/xpra
+    echo "exit\n''''" >> $out/bin/xpra
+    cat $out/bin/.xpra-wrapped >> $out/bin/xpra
+    rm $out/bin/xpra.tmp
+    chmod +x $out/bin/xpra
+  '';

   # append module paths to xorg.conf
   postInstall = ''
```
