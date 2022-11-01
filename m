From: "Hyperfae" <Hyperfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build gamescope
Date: Tue, 01 Nov 2022 16:44:42 +0000
Message-ID: <189464.c1298817192@nixpkgs.nixlore.dev>
In-Reply-To: <189464@nixpkgs.nixlore.dev>
References: <189464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189464#issuecomment-1298817192
X-GitHub-Login: Hyperfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having the same issue, and this patch seems to have resolved it:
```patch
diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
index 7e4003c6..b8828bba 100644
--- a/pkgs/applications/window-managers/gamescope/default.nix
+++ b/pkgs/applications/window-managers/gamescope/default.nix
@@ -22,6 +22,7 @@
 , wlroots
 , libliftoff
 , lib
+, cmake
 , makeBinaryWrapper
 }:
 let
@@ -45,6 +46,7 @@ stdenv.mkDerivation {
     pkg-config
     ninja
     makeBinaryWrapper
+    cmake
   ];
 
   buildInputs = [
```
