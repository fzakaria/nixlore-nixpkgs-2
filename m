From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Fri, 02 Dec 2022 19:10:39 +0000
Message-ID: <200179.c1335694303@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1335694303
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that works.

```patch
diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
index f40ec45280e..110eaef388e 100644
--- a/pkgs/applications/audio/gtkcord4/default.nix
+++ b/pkgs/applications/audio/gtkcord4/default.nix
@@ -9,6 +9,7 @@
 , lib
 , pango
 , pkg-config
+, wrapGAppsHook
 }:
 
 buildGoModule rec {
@@ -25,6 +26,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     gobject-introspection
     pkg-config
+    wrapGAppsHook
   ];
 
   buildInputs = [
```
