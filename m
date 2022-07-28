From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: do no depend on buildPackages.pipewire
Date: Thu, 28 Jul 2022 04:03:04 +0000
Message-ID: <183193.patch.6c83dc0af75b@nixpkgs.nixlore.dev>
In-Reply-To: <183193@nixpkgs.nixlore.dev>
References: <183193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183193/commits/6c83dc0af75b29cb92b7cf10758648361602b570
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces the dependency chain of cross-compiled pipewire and as such
reduces the compilation time

confirmed that the json files did not change

$ nix why-depends "/nix/store/mkzpi8c9k30bazylpnklsk1yzl77d3j5-sway-unwrapped-aarch64-unknown-linux-gnu-1.7.drv" "/nix/store/zz112z16jji08wj13dcbmy79xz7nql8n-mesa-22.1.4.drv" --derivation
/nix/store/mkzpi8c9k30bazylpnklsk1yzl77d3j5-sway-unwrapped-aarch64-unknown-linux-gnu-1.7.drv
└───/nix/store/n2k1plc300625yh5lalv13py7ca1m783-wlroots-aarch64-unknown-linux-gnu-0.15.1.drv
    └───/nix/store/69vinc0xsyinx4wan9g87myzaq4gw8b9-ffmpeg-aarch64-unknown-linux-gnu-4.4.2.drv
        └───/nix/store/14d1gq7qw68lpwmfww8dkqm7lxqn033i-SDL2-aarch64-unknown-linux-gnu-2.0.22.drv
            └───/nix/store/bvaivv3p8c2q4m51qfqb405495kn2461-pipewire-aarch64-unknown-linux-gnu-0.3.56.drv
                └───/nix/store/mpk9nqbarpd9ds07qbargz3fckn31fra-pipewire-0.3.56.drv
                    └───/nix/store/8fyy06ycxzkxm3533ygq2nwl1blsggkq-ffmpeg-4.4.2.drv
                        └───/nix/store/6j5incgzp9jwgq8j5ycgb9fgp5zzh16k-SDL2-2.0.22.drv
                            └───/nix/store/zz112z16jji08wj13dcbmy79xz7nql8n-mesa-22.1.4.drv
---
 .../development/libraries/pipewire/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 991ac1ad594c..d8684e26b635 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -187,17 +187,13 @@ let
 
     postInstall = ''
       mkdir $out/nix-support
-      ${if (stdenv.hostPlatform == stdenv.buildPlatform) then ''
-        pushd $lib/share/pipewire
-        for f in *.conf; do
-          echo "Generating JSON from $f"
-
-          $out/bin/spa-json-dump "$f" > "$out/nix-support/$f.json"
-        done
-        popd
-      '' else ''
-        cp ${buildPackages.pipewire}/nix-support/*.json "$out/nix-support"
-      ''}
+      pushd $lib/share/pipewire
+      for f in *.conf; do
+        echo "Generating JSON from $f"
+
+        ${stdenv.targetPlatform.emulator buildPackages} $out/bin/spa-json-dump "$f" > "$out/nix-support/$f.json"
+      done
+      popd
 
       ${lib.optionalString enableSystemd ''
         moveToOutput "share/systemd/user/pipewire-pulse.*" "$pulse"
