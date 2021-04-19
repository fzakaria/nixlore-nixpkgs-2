From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removed string interpolation and an extra toString
Date: Mon, 19 Apr 2021 17:03:26 +0000
Message-ID: <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883/commits/f442957911c2e1354863285dbb42bcd2c1e24c90
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 2f750c5f5c62..ca6e879382e3 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -76,7 +76,7 @@ rec {
                 else [""];
               fn = pkgs.lib.findFirst (fn: builtins.pathExists fn) null
                 (builtins.concatLists
-                  (map (path: map (ext: toString "${path}/${dep.name}${ext}") exts) searchPath')
+                  (map (path: map (ext: path + "/" + dep.name + ext) exts) searchPath')
                 );
             in if fn != null then [{key = fn;}] ++ xs
                else xs;
