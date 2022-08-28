From: "Solene Rapenne" <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] find-tarballs.nix: isPatch should be defined only when postFetch is not empty
Date: Sun, 28 Aug 2022 13:01:57 +0000
Message-ID: <188626.patch.956555eca7a2@nixpkgs.nixlore.dev>
In-Reply-To: <188626@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626/commits/956555eca7a2f6e4483dd036afdb44ddcf6f8ca5
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/find-tarballs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 32fb5ea0111c..685a33d137ce 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -14,7 +14,7 @@ let
     operator = const [ ];
   });
 
-  urls = map (drv: { url = head (drv.urls or [ drv.url ]); hash = drv.outputHash; isPatch = (drv?postFetch); type = drv.outputHashAlgo; name = drv.name; }) fetchurlDependencies;
+  urls = map (drv: { url = head (drv.urls or [ drv.url ]); hash = drv.outputHash; isPatch = (drv?postFetch && drv.postFetch != ""); type = drv.outputHashAlgo; name = drv.name; }) fetchurlDependencies;
 
   fetchurlDependencies =
     filter
