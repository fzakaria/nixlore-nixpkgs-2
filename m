From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Wed, 03 Feb 2021 13:01:36 +0000
Message-ID: <111621.c772490375@nixpkgs.nixlore.dev>
In-Reply-To: <111621@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#issuecomment-772490375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111621` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- giada
- rtl_433
- welle-io

  1 package failed to build and already failed to build on hydra master:

- rtmidi: log https://termbin.com/6kho <https://termbin.com/6kho>

1 package built:

- rtaudio

Please apply the darwin patch:
```diff
diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
index 5ef525f9e11..7f454723a7b 100644
--- a/pkgs/development/libraries/audio/rtmidi/default.nix
+++ b/pkgs/development/libraries/audio/rtmidi/default.nix
@@ -9,7 +9,9 @@
 , jackSupport ? true
 , jack
 , coremidiSupport ? stdenv.hostPlatform.isDarwin
+, CoreAudio
 , CoreMIDI
+, CoreServices
 }:
 
 stdenv.mkDerivation rec {
@@ -49,7 +51,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional alsaSupport alsaLib
     ++ lib.optional jackSupport jack
-    ++ lib.optional coremidiSupport CoreMIDI;
+    ++ lib.optionals coremidiSupport [ CoreAudio CoreMIDI CoreServices ];
 
   cmakeFlags = [
     "-DRTMIDI_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5c8fd41013..1c8b6d3c0c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7300,7 +7300,7 @@ in
 
   rtmidi = callPackage ../development/libraries/audio/rtmidi {
     jack = libjack2;
-    inherit (darwin.apple_sdk.frameworks) CoreMIDI;
+    inherit (darwin.apple_sdk.frameworks) CoreAudio CoreMIDI CoreServices;
   };
 
   openmpi = callPackage ../development/libraries/openmpi { };
```
