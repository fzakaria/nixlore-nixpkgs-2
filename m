From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3: fix sitecustomize
Date: Tue, 27 Jun 2023 20:08:36 +0000
Message-ID: <240187.patch.d16cbdfda9d1@nixpkgs.nixlore.dev>
In-Reply-To: <240187@nixpkgs.nixlore.dev>
References: <240187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240187/commits/d16cbdfda9d18cdd0a60bf9e85f4cd2be5c20af3
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a stop-gap solution for pypy3.withPackages to actually find
the correct site-packages directory
---
 pkgs/development/interpreters/python/pypy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 84af77bade9e..b612b361bf29 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -123,7 +123,8 @@ in with passthru; stdenv.mkDerivation rec {
     ln -s $out/${executable}-c/lib-python/${if isPy3k then "3" else pythonVersion} $out/lib/${libPrefix}
 
     # Include a sitecustomize.py file
-    cp ${../sitecustomize.py} $out/${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"}/sitecustomize.py
+    mkdir -p $out/${libPrefix}-c/${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"}
+    cp ${../sitecustomize.py} $out/${libPrefix}-c/${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"}/sitecustomize.py
 
     runHook postInstall
   '';
