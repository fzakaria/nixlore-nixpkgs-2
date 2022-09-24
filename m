From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: fix confusing eval error
Date: Sat, 24 Sep 2022 14:52:15 +0000
Message-ID: <192775.patch.9ce9887ad715@nixpkgs.nixlore.dev>
In-Reply-To: <192775@nixpkgs.nixlore.dev>
References: <192775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192775/commits/9ce9887ad715ad21f3fda31334230458f2ab7ecc
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/187109
---
 pkgs/development/libraries/gobject-introspection/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 4b3fa1a19819..a2e1abb03766 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -24,7 +24,9 @@ in
 
     (
       export bash="${buildPackages.bash}"
+    '' + lib.optionalString (stdenv.targetPlatform.emulatorAvailable buildPackages) ''
       export emulator=${lib.escapeShellArg (stdenv.targetPlatform.emulator buildPackages)}
+    '' + ''
       export buildobjdump="${buildPackages.stdenv.cc.bintools}/bin/objdump"
 
       export targetgir="${lib.getDev (targetPackages.gobject-introspection-unwrapped.override argsForTarget)}"
