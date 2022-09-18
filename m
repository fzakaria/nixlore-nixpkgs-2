From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Remove useless code around start
Date: Sun, 18 Sep 2022 03:30:15 +0000
Message-ID: <191733.patch.dc5967b13235@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/dc5967b13235e37f50bfa1164ba863fb6418e359
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index fe9b06986c1e..feb5f9637ba1 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -171,7 +171,7 @@ let
         else
           lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or {}));
       genPlugin = packageName: {start ? [], opt ? []}:
-        (map (p: { plugin = p; optional = false; }) start) ++ (map (p: { plugin = p; optional = true; }) opt);
+        start ++ (map (p: { plugin = p; optional = true; }) opt);
 
       res = makeNeovimConfig {
         inherit withPython3;
