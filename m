From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Wed, 17 Nov 2021 21:37:34 +0000
Message-ID: <146382.c972075706@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-972075706
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it how does one get meaningful debug symbols out of firefox? `coredumpctl debug` is very sad:

```
(gdb) bt
#0  0x00007f4b8b7b18bd in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#1  0x00007f4b8b7b1464 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#2  0x00007f4b8b7a8780 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#3  0x00007f4b8b7aa4db in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#4  0x00007f4b8b7abc9a in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#5  0x00007f4b89936316 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#6  0x00007f4b89936cee in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#7  0x00007f4b899351a8 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#8  0x00007f4b89935d21 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#9  0x00007f4b898e6b5a in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#10 0x00007f4b898e643d in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#11 0x00007f4b898f208e in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#12 0x00007f4b88dddf57 in ?? () from /nix/store/353ska4r4xsgm5g81ps2jbz6z92rawm2-firefox-94.0.1/lib/firefox/libxul.so
#13 0x00007f4b91e06b90 in _pt_root () from /nix/store/2b07km2xzipdhjwh7f35bmkjxnk5x5zx-nspr-4.32/lib/libnspr4.so
#14 0x00007f4b92159d3e in start_thread () from /nix/store/z56jcx3j1gfyk4sv7g8iaan0ssbdkhz1-glibc-2.33-56/lib/libpthread.so.0
#15 0x00007f4b91f2643f in clone () from /nix/store/z56jcx3j1gfyk4sv7g8iaan0ssbdkhz1-glibc-2.33-56/lib/libc.so.6
```

I tried patching in the below, but got no symbols:

```diff
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -289,10 +289,12 @@ buildStdenv.mkDerivation ({
   ++ (if debugBuild then [ "--enable-debug" "--enable-profiling" ]
                     else ([ "--disable-debug"
                            "--enable-optimize"
-                           "--enable-strip" ] ++ releaseFlags))
+                           "--disable-strip" ] ++ releaseFlags))
   ++ lib.optional enableOfficialBranding "--enable-official-branding"
   ++ extraConfigureFlags;

+  dontStrip = true;
+
   postConfigure = ''
     cd obj-*
   '';
```

Is there a generic way to get the symbols? Or maybe it's a good opportunity to add them to `firefox` specifically?
