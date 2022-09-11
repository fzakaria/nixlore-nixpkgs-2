From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add emulatorAvailable
Date: Sun, 11 Sep 2022 10:53:56 +0000
Message-ID: <189314.r1103280135@nixpkgs.nixlore.dev>
In-Reply-To: <189314@nixpkgs.nixlore.dev>
References: <189314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189314#pullrequestreview-1103280135
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A few nits but this is useful.

This PR allows for patches like

```patch
diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 4b3fa1a1981..a2e1abb0376 100644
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
```

that would fix https://github.com/NixOS/nixpkgs/issues/187109.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
