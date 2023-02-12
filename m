From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sun, 12 Feb 2023 19:02:24 +0000
Message-ID: <215316.c1427107897@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1427107897
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 80e159d9545..07a82bbc24c 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -32,6 +32,7 @@
 , enableCli ? true
 , installLib ? false
 , apparmorRulesFromClosure
+, Foundation
 }:
 
 let
@@ -62,6 +63,12 @@ in stdenv.mkDerivation {
       "-DENABLE_DAEMON=${mkFlag enableDaemon}"
       "-DENABLE_CLI=${mkFlag enableCli}"
       "-DINSTALL_LIB=${mkFlag installLib}"
+    ] ++ lib.optionals stdenv.isDarwin [
+      # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
+      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+
+      # This doesn't work on Darwin, see #214945.
+      "-DRUN_CLANG_TIDY=OFF"
     ];
 
   nativeBuildInputs = [
@@ -90,7 +97,7 @@ in stdenv.mkDerivation {
   ++ lib.optionals enableGTK3 [ gtk3 gtkmm3 xorg.libpthreadstubs ]
   ++ lib.optionals enableSystemd [ systemd ]
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
-  ++ lib.optionals stdenv.isDarwin [ libiconv ];
+  ++ lib.optionals stdenv.isDarwin [ libiconv Foundation ];
 
   postInstall = ''
     mkdir $apparmor
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72a973650f7..1c7bef1076b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33334,7 +33334,9 @@ with pkgs;
 
   transcribe = callPackage ../applications/audio/transcribe { };
 
-  transmission = callPackage ../applications/networking/p2p/transmission { };
+  transmission = darwin.apple_sdk_11_0.callPackage ../applications/networking/p2p/transmission {
+    inherit (darwin.apple_sdk_11_0.frameworks) Foundation;
+  };
   libtransmission = transmission.override {
     installLib = true;
     enableDaemon = false;
```

(Did you want the inputs to be sorted somehow? e.g. I see you added `gtkmm3` alphabetically in both the `callPackage` args and the `buildInputs` entry. Feel free to edit it to do that if you want.)
