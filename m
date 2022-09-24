From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sat, 24 Sep 2022 12:29:01 +0000
Message-ID: <188187.c1256957806@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1256957806
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to tweak your flake a bit to get it working on my system with dwm, sound works too!
```diff
diff --git a/flake.nix b/flake.nix
index 401d2ee..915e7f4 100644
--- a/flake.nix
+++ b/flake.nix
@@ -64,7 +64,7 @@

             nativeBuildInputs = with pkgs; [ cmake ];

-            buildInputs = with pkgs; [ libpulseaudio ];
+            buildInputs = with pkgs; [ libpulseaudio alsa-lib libjack2 pipewire ];

             # for now
             # googletest is a submodule which is broken with flakes
@@ -166,6 +166,7 @@
             ];

             buildInputs = with pkgs; [
+              libpulseaudio alsa-lib libjack2 pipewire
               SDL2
               pugixml
               imgui
@@ -204,12 +205,11 @@
             postInstall = ''
               mkdir -p $out/bin
               cp ../bin/Cemu_release $out/bin/
-            '';
-
-            postFixup = ''
               wrapProgram $out/bin/Cemu_release \
-                --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath [ pkgs.libpulseaudio pkgs.vulkan-loader ]}
+                --prefix LD_LIBRARY_PATH : ${with pkgs; lib.makeLibraryPath [ libpulseaudio alsa-lib libjack2 pipewire vulkan-loader ]}
             '';
+
+              meta.mainProgram = "Cemu_release";
           };

           defaultPackage = self.packages.${system}.cemu;
```
