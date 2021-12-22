From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jackaudio: remove unneeded PKGCONFIG variable
Date: Wed, 22 Dec 2021 19:29:27 +0000
Message-ID: <151811.patch.a13f4f6c1cfa@nixpkgs.nixlore.dev>
In-Reply-To: <151811@nixpkgs.nixlore.dev>
References: <151811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151811/commits/a13f4f6c1cfaa02531abf37f18029ebe0a136e96
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed anymore after setting this correctly in the wafHook.
---
 pkgs/misc/jackaudio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 92574231549e..2f7ffeb89f32 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -48,8 +48,6 @@ stdenv.mkDerivation rec {
         --replace /bin/bash ${bash}/bin/bash
   '';
 
-  PKGCONFIG = "${stdenv.cc.targetPrefix}pkg-config";
-
   dontAddWafCrossFlags = "true";
   wafConfigureFlags = [
     "--classic"
