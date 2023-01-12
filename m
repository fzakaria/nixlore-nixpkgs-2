From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] flutter.mkFlutterApp: allow setting additional NIX_CFLAGS_COMPILE
Date: Thu, 12 Jan 2023 01:43:23 +0000
Message-ID: <210287.patch.eb900ab1072d@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287/commits/eb900ab1072dfe2ffeccea36e38c6a96346a32f6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index a5d6108513ce..2f126ac10e91 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -187,7 +187,7 @@ let
 
   # TODO: do we need this?
   NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath self.buildInputs}";
-  NIX_CFLAGS_COMPILE = "-I${xorg.libX11}/include";
+  NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -I${xorg.libX11}/include";
   LD_LIBRARY_PATH = lib.makeLibraryPath self.buildInputs;
 
   configurePhase = ''
