From: "Leon" <leonvankammen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searx: 1.0.0 -> 1.0.1
Date: Wed, 27 Oct 2021 10:40:26 +0000
Message-ID: <143121.patch.b04d7677e6c5@nixpkgs.nixlore.dev>
In-Reply-To: <143121@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121/commits/b04d7677e6c5c1176d3e7fd439b5a35b0a51acdc
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/searx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index dc00f2396db7..bf31a3fdeda3 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -59,7 +59,7 @@ toPythonModule (buildPythonApplication rec {
   pythonImportsCheck = [ "searx" ];
 
   postInstall = ''
-    # change default password (otherwise it wont run)
+    # change default secret key (otherwise it wont run)
     sed -i 's/ultrasecretkey/'$RANDOM'/g' $out/lib/python*/site-packages/searx/settings.yml
     # Create a symlink for easier access to static data
     mkdir -p $out/share
