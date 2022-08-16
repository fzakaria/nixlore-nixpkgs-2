From: "Anton Bulakh" <self@necauqua.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/awesome: fix luaModules using pkgs.lua instead of awesome.lua
Date: Tue, 16 Aug 2022 01:32:31 +0000
Message-ID: <186876.patch.ba1fc5d5b327@nixpkgs.nixlore.dev>
In-Reply-To: <186876@nixpkgs.nixlore.dev>
References: <186876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186876/commits/ba1fc5d5b327284e652ffa84f39c6b8f4be02db2
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/awesome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
index 8db7d86c72c6..a134feabe438 100644
--- a/nixos/modules/services/x11/window-managers/awesome.nix
+++ b/nixos/modules/services/x11/window-managers/awesome.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.services.xserver.windowManager.awesome;
   awesome = cfg.package;
-  getLuaPath = lib : dir : "${lib}/${dir}/lua/${pkgs.luaPackages.lua.luaversion}";
+  getLuaPath = lib: dir: "${lib}/${dir}/lua/${awesome.lua.luaversion}";
   makeSearchPath = lib.concatMapStrings (path:
     " --search " + (getLuaPath path "share") +
     " --search " + (getLuaPath path "lib")
