From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] mark lua-resty-session as broken
Date: Tue, 03 Oct 2023 15:51:42 +0000
Message-ID: <258819.patch.9a48adc31962@nixpkgs.nixlore.dev>
In-Reply-To: <258819@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819/commits/9a48adc3196236b38772cb217160012a7aa04c27
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index bd24eb501670..03b70fd1f9a9 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -386,6 +386,11 @@ with prev;
     ];
   });
 
+  lua-resty-session =  prev.lua-resty-session.overrideAttrs (oa: {
+    # lua_pack and lua-ffi-zlib are unpackaged, causing this package to not evaluate
+    meta.broken = true;
+  });
+
   lua-yajl =  prev.lua-yajl.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       yajl
