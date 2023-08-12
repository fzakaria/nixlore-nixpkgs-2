From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: re-add USE_SYSTEM_FREETYPE functionality
Date: Sat, 12 Aug 2023 22:57:44 +0000
Message-ID: <248753.c1676135239@nixpkgs.nixlore.dev>
In-Reply-To: <248753@nixpkgs.nixlore.dev>
References: <248753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248753#issuecomment-1676135239
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if these are all the tests there are to run, given [musescore/MuseScore@`efd683d`/CMakeLists.txt#L48-L49](https://github.com/musescore/MuseScore/blob/efd683db329e2588a04d1828a2c3b140d0a25a55/CMakeLists.txt#L48-L49)

See however: https://github.com/musescore/MuseScore/blob/efd683db329e2588a04d1828a2c3b140d0a25a55/CMakeLists.txt#L220

The failure you observed might be fixable if you'd do something like this:

```diff
diff --git i/pkgs/applications/audio/musescore/default.nix w/pkgs/applications/audio/musescore/default.nix
index ecc2ccf875f2..034f1411b440 100644
--- i/pkgs/applications/audio/musescore/default.nix
+++ w/pkgs/applications/audio/musescore/default.nix
@@ -131,6 +131,11 @@ in stdenv'.mkDerivation rec {
     alsa-lib
   ];
 
+  # Tests link to qt and require this
+  preCheck = ''
+    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+  '';
+
   postInstall = ''
     # Remove unneeded bundled libraries and headers
     rm -r $out/{include,lib}
```

Haven't tested.
