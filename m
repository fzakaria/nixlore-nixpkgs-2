From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crazydiskinfo: init at version 1.1.0
Date: Mon, 16 Jan 2023 06:10:21 +0000
Message-ID: <210978.c1383538854@nixpkgs.nixlore.dev>
In-Reply-To: <210978@nixpkgs.nixlore.dev>
References: <210978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210978#issuecomment-1383538854
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/misc/crazydiskinfo/default.nix b/pkgs/applications/misc/crazydiskinfo/default.nix
index 562e79d3f4a..a94194ca6e8 100644
--- a/pkgs/applications/misc/crazydiskinfo/default.nix
+++ b/pkgs/applications/misc/crazydiskinfo/default.nix
@@ -15,14 +15,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses libatasmart ];
 
-  configurePhase = ''
-    mkdir build
-    cd build
-    cmake ..
-  '';
-
-  installPhase = "install -D crazy $out/bin/crazy";
-
   meta = with lib; {
     description = "crazydiskinfo provides a TUI that surfaces smart data and uses Crystal Disk Info's algorithm for disk health and temperatures.";
     homepage = "https://github.com/otakuto/crazydiskinfo";
```
Works just fine for me.
