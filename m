From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Thu, 27 Jul 2023 21:40:07 +0000
Message-ID: <226771.c1654621556@nixpkgs.nixlore.dev>
In-Reply-To: <226771@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#issuecomment-1654621556
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is meant to be for the CLI rather than the GUI, so I think most of the `nix-init` changes are red herrings. This gets it building and seemingly working for me. I also took the liberty of updating to the latest 0.9.0; I have omitted the long and mechanical `Cargo.lock` changes that are required; just replace it with [the one in the relevant upstream tag](https://raw.githubusercontent.com/ow-mods/ow-mod-man/cli_v0.9.0/Cargo.lock). (Maybe I should start publishing branches for these.)

```diff
diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
index 0d1e6380d7b..bdb833e223b 100644
--- a/pkgs/applications/misc/owmods-cli/default.nix
+++ b/pkgs/applications/misc/owmods-cli/default.nix
@@ -1,26 +1,29 @@
 { lib
-, pkg-config
-, openssl
-, libsoup
+, stdenv
 , fetchFromGitHub
+, rustPlatform
+, pkg-config
 , installShellFiles
-, rustPlatform }:
+, zstd
+, openssl
+, Security
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "owmods-cli";
-  version = "0.2.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Bwc9876";
     repo = "ow-mod-man";
     rev = "cli_v${version}";
-    sha256 = "FtfGn6YzjwLn5gGOuG2nKR93wmR4wUYNou3oZiVG+zY=";
+    hash = "sha256-Qk2SHbnDLDYwlVGBvjuwEbuOFz2B19xAbZO2vEsMaHs=";
   };
 
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
-      "tauri-plugin-fs-watch-0.1.0" = "sha256-Ei0j7UNzsK45c8fEV8Yw3pyf4oSG5EYgLB4BRfafq6A=";
+      "tauri-plugin-window-state-0.1.0" = "sha256-M6uGcf4UWAU+494wAK/r2ta1c3IZ07iaURLwJJR9F3U=";
     };
   };
 
@@ -30,26 +33,33 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    zstd
+  ] ++ lib.optionals stdenv.isLinux [
     openssl
-    libsoup
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
   ];
 
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
   buildAndTestSubdir = "owmods_cli";
 
   postInstall = ''
     cargo xtask dist_cli
     installManPage man/man*/*
     installShellCompletion --cmd owmods \
-    dist/cli/completions/owmods.{bash,fish,zsh}
+      dist/cli/completions/owmods.{bash,fish,zsh}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "CLI version of the mod manager for Outer Wilds Mod Loader";
     homepage = "https://github.com/Bwc9876/ow-mod-man/tree/main/owmods_cli";
     downloadPage = "https://github.com/Bwc9876/ow-mod-man/releases/tag/cli_v${version}";
     changelog = "https://github.com/Bwc9876/ow-mod-man/releases/tag/cli_v${version}";
     mainProgram = "owmods";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ locochoco ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ locochoco ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9d25a8ea70..b1940d257a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38870,7 +38870,9 @@ with pkgs;
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   });
 
-  owmods-cli = callPackage ../applications/misc/owmods-cli { };
+  owmods-cli = callPackage ../applications/misc/owmods-cli {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   r128gain = callPackage ../applications/audio/r128gain { };
 
```

P.S. I want to thank @drupol for thinking about Darwin and tagging us in when we can help out :)
