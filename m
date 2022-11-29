From: "Kirens" <dev@erik.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lua: change phase of luarocks-move-data hook
Date: Tue, 29 Nov 2022 21:30:52 +0000
Message-ID: <203666.patch.c28a1c8d4e43@nixpkgs.nixlore.dev>
In-Reply-To: <203666@nixpkgs.nixlore.dev>
References: <203666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203666/commits/c28a1c8d4e4330db57ebf996745fb56a248b07e7
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run just after luarocks installs the package. Crucially, this happens
just before _vim-gen-doc-hook_ is run, making sure `$out/doc` is
properly installed so that vimPlugins' `doc/tags` are generated.
---
 pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh b/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh
index 9870c9976eae..f12af54760ee 100644
--- a/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh
+++ b/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh
@@ -12,4 +12,4 @@ luarocksMoveDataHook () {
 }
 
 echo "Using luarocksMoveDataHook"
-preDistPhases+=" luarocksMoveDataHook"
+postInstallHooks+=(luarocksMoveDataHook)
