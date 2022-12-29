From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.makeOverridable: allow attrs for overrideAttrs
Date: Thu, 29 Dec 2022 20:37:00 +0000
Message-ID: <208276.patch.0eb946794333@nixpkgs.nixlore.dev>
In-Reply-To: <208276@nixpkgs.nixlore.dev>
References: <208276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208276/commits/0eb946794333737beb041ca35c01957bf0e1bda1
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index bd7ee3c83b8c..ade1d8034e64 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -86,7 +86,9 @@ rec {
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
-            overrideResult (x: x.overrideAttrs fdrv);
+            if lib.isFunction fdrv then
+              overrideResult (x: x.overrideAttrs fdrv)
+            else overrideResult (x: (x.overrideAttrs(_: fdrv)));
         }
       else if lib.isFunction result then
         # Transform the result into a functor while propagating its arguments
