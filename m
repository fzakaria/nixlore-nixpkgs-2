From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Tue, 30 May 2023 07:34:56 +0000
Message-ID: <223593.c1567917638@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1567917638
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we change `installPhase` for plugin like this? I had various errors with current implementation and custom steps in `specialPlugin` attrset 
```
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 4954e133d71..4f519aa55a0 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -28,7 +28,11 @@ let
     else
       stdenv.mkDerivation ({
         name = "jetbrains-plugin-${id}";
-        installPhase = "mkdir $out && cp -r . $out";
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out && cp -r . $out
+          runHook postInstall
+        '';
         src = files."${file}";
       } // specialPluginsInfo."${id}");
```
