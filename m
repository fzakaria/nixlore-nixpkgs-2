From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.1 -> 1.1.1
Date: Thu, 30 Jul 2020 22:47:56 +0000
Message-ID: <94110.c666756526@nixpkgs.nixlore.dev>
In-Reply-To: <94110@nixpkgs.nixlore.dev>
References: <94110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94110#issuecomment-666756526
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
index c0f5aec1e4d..21bc7aeceec 100644
--- a/pkgs/tools/misc/lorri/default.nix
+++ b/pkgs/tools/misc/lorri/default.nix
@@ -12,7 +12,7 @@
 , Security
 }:
 
-(rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage rec {
   pname = "lorri";
   version = "1.1.1";
 
@@ -35,6 +35,8 @@
   cargoSha256 = "16asbpq47f3zcv4j9rzqx9v1317qz7xjr7dxd019vpr88zyk4fi1";
   doCheck = false;
 
+  outputs = [ "out" "man" "doc" ];
+
   BUILD_REV_COUNT = src.revCount or 1;
   RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix {};
 
@@ -63,7 +65,4 @@
       nixos = nixosTests.lorri;
     };
   };
-}).overrideAttrs (old: {
-  # add man and doc outputs to put our documentation into
-  outputs = old.outputs or [ "out" ] ++ [ "man" "doc" ];
-})
+}
```
