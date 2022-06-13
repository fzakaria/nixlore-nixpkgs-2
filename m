From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.lua: unbreak build
Date: Mon, 13 Jun 2022 11:38:56 +0000
Message-ID: <177508.patch.48079c39521b@nixpkgs.nixlore.dev>
In-Reply-To: <177508@nixpkgs.nixlore.dev>
References: <177508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177508/commits/48079c39521bc2b639ac2ca7ab2f87841de20e99
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 2b8e2ac7f793..e26feea95721 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -219,10 +219,11 @@ in
       rev = "v0.10.15";
       sha256 = "1j216isp0546hycklbr5wi8mlga5hq170hk7f2sm16sfavlkh5gz";
     };
-    inputs = [ pkgs.luajit ];
+    inputs = [ pkgs.luajit pkgs.pcre ];
     preConfigure = ''
       export LUAJIT_LIB="${pkgs.luajit}/lib"
       export LUAJIT_INC="${pkgs.luajit}/include/luajit-2.0"
+      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -lpcre"
     '';
     allowMemoryWriteExecute = true;
   };
