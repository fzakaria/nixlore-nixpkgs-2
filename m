From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lowdown: fix preConfigure
Date: Sun, 30 May 2021 23:15:01 +0000
Message-ID: <125004.patch.05ddbbe148de@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004/commits/05ddbbe148deac00c8ecbaae5c9ffe4d9124f3e7
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 174052b9aecb..6e8da3dd110b 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     echo 'HAVE_SANDBOX_INIT=0' > configure.local
-  ''
-    "echo 'HAVE_SANDBOX_INIT=0' > configure.local";
+  '';
 
   configurePhase = ''
     runHook preConfigure
