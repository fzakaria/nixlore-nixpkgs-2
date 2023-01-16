From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 16 Jan 2023 04:02:50 +0000
Message-ID: <209770.c1383450200@nixpkgs.nixlore.dev>
In-Reply-To: <209770@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#issuecomment-1383450200
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
index 12939c7b183..36864b4a1c3 100644
--- a/pkgs/applications/graphics/litemdview/default.nix
+++ b/pkgs/applications/graphics/litemdview/default.nix
@@ -3,9 +3,7 @@
 , fetchFromGitea
 , fetchpatch
 , gtkmm3
-, autoconf
-, automake
-, libtool
+, autoreconfHook
 , pkg-config
 }:
 
@@ -27,14 +25,10 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
     pkg-config
-    libtool
   ];
 
-  preConfigure = "./bootstrap";
-
   meta = with lib; {
     homepage = "https://notabug.org/g0tsu/litemdview";
     description = "A suckless markdown viewer";
```
With this change, I think it should be good to go, unless you want to add any `passthru.tests`. Hard to test a GUI app, though.
