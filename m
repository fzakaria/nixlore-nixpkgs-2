From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Sat, 29 Jul 2023 17:43:50 +0000
Message-ID: <243448.c1656804508@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1656804508
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like the folder name is mis-match, there's an extra `-`
> https://user-images.githubusercontent.com/1792574/256991372-3447ba75-f2de-4e6b-9ffb-e64b448c0331.png

This patch should take care of the naming issue:
```patch
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 5685ddebd78..23d8441be36 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -64,7 +64,7 @@ let
     '';
   mkPlatformArtifactLinkCommand = { artifact, os, architecture, variant ? null }:
     let
-      artifactDirectory = "${os}-${architecture}${lib.optionalString (variant != null) "-${variant}"}";
+      artifactDirectory = "${os}${lib.optionalString (architecture != null && architecture != "") "-${architecture}"}${lib.optionalString (variant != null) "-${variant}"}";
     in
     ''
       mkdir -p $out/artifacts/engine/${artifactDirectory}
```
EDIT: Outdated. Not needed anymore.
