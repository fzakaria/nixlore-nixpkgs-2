From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Tue, 17 Aug 2021 20:25:39 +0000
Message-ID: <134523.c900606430@nixpkgs.nixlore.dev>
In-Reply-To: <134523@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#issuecomment-900606430
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise there's double wrapping  
```diff
diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
index dcc6256bc1b..443dd3f1fb1 100644
--- a/pkgs/applications/editors/bluej/default.nix
+++ b/pkgs/applications/editors/bluej/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     wrapGAppsHook
   ];
 
+  dontWrapGApps = true;
+
   unpackPhase = ''
     ar xf $src
     tar xf data.tar.xz
@@ -27,6 +29,7 @@ stdenv.mkDerivation rec {
     cp -r usr/* $out
 
     makeWrapper ${jdk}/bin/java $out/bin/bluej \
+      ''${gappsWrapperArgs[@]} \
       --add-flags "-Djavafx.embed.singleThread=true -Dawt.useSystemAAFontSettings=on -Xmx512M -cp \"$out/share/bluej/bluej.jar\" bluej.Boot"
   '';
 
```
