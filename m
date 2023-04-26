From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb71: 7.1.26 -> 7.1.30
Date: Wed, 26 Apr 2023 13:35:35 +0000
Message-ID: <228323.patch.e068055c01bc@nixpkgs.nixlore.dev>
In-Reply-To: <228323@nixpkgs.nixlore.dev>
References: <228323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228323/commits/e068055c01bcd5ec630b9f75c7aa999e3b7267d8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix   | 2 ++
 pkgs/servers/foundationdb/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index d46502601c2a..6f22fb02a3d0 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -85,6 +85,8 @@ let
             "-DOPENSSL_SSL_LIBRARY=${ssl.out}/lib/libssl.so"
           ];
 
+        hardeningDisable = [ "fortify" ];
+
         env.NIX_CFLAGS_COMPILE = toString [
           # Needed with GCC 12
           "-Wno-error=missing-template-keyword"
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 9a6faac0562b..5dc25e011011 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -89,8 +89,8 @@ in with builtins; {
   };
 
   foundationdb71 = cmakeBuild {
-    version = "7.1.26";
-    sha256  = "sha256-IVUFC2Z/nJAeKr/TtEiHAo+1HUeZuSZ2birwJtiYZx0=";
+    version = "7.1.30";
+    sha256  = "sha256-dAnAE1m2NZLHgP4QJvURBPcxArXvWWdhqEYwh3tU+tU";
     boost   = boost178;
     ssl     = openssl;
 
