From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] lib.hydraJob: Accept __cleanAttrs packages
Date: Sun, 19 Feb 2023 23:31:02 +0000
Message-ID: <217243.patch.dc32ea5daf90@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/dc32ea5daf9005bf5b9a6208793a4c36270a28fa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 20fea784fe32..d820dc140c4f 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -256,7 +256,8 @@ rec {
       outputs = drv.outputs or ["out"];
 
       commonAttrs =
-        { inherit (drv) name system meta; inherit outputs; }
+        { inherit (drv) name meta; inherit outputs; }
+        // lib.optionalAttrs (drv?system) { inherit (drv) system; }
         // lib.optionalAttrs (drv._hydraAggregate or false) {
           _hydraAggregate = true;
           constituents = map hydraJob (lib.flatten drv.constituents);
