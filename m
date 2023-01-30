From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] binutils: advertise binutils plugin API on darwin, it should just work
Date: Mon, 30 Jan 2023 22:25:44 +0000
Message-ID: <213662.patch.b73942bc8e5b@nixpkgs.nixlore.dev>
In-Reply-To: <213662@nixpkgs.nixlore.dev>
References: <213662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213662/commits/b73942bc8e5bf4830ef11a285e62d07772f8fbbb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index b352410e2136..0d7e12a51fb1 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -246,7 +246,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Having --enable-plugins is not enough, system has to support
     # dlopen() or equivalent. See config/plugins.m4 and configure.ac
     # (around PLUGINS) for cases that support or not support plugins.
-    hasPluginAPI = enableGold && !stdenv.isDarwin;
+    # No platform specific filters yet here.
+    hasPluginAPI = enableGold;
   };
 
   meta = with lib; {
