From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Make genPlugin mappings explicit based on opt
Date: Sun, 18 Sep 2022 03:30:10 +0000
Message-ID: <191733.patch.7c14cbeace11@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/7c14cbeace116d650fbdcfb260d5f844c78bee72
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 5f9a3e6a7ddc..fe9b06986c1e 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -170,8 +170,8 @@ let
           throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
         else
           lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or {}));
-      genPlugin = packageName: {start ? [], opt?[]}:
-        start ++ (map (p: { plugin = p; optional = true; }) opt);
+      genPlugin = packageName: {start ? [], opt ? []}:
+        (map (p: { plugin = p; optional = false; }) start) ++ (map (p: { plugin = p; optional = true; }) opt);
 
       res = makeNeovimConfig {
         inherit withPython3;
