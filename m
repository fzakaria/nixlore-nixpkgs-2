From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] cutomisation.nix: Remove a `//`
Date: Sun, 19 Feb 2023 23:31:07 +0000
Message-ID: <217243.patch.b7477b933255@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/b7477b9332556d90f834806fb839e3071ad35c34
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d820dc140c4f..ea7e234e79a2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -256,8 +256,9 @@ rec {
       outputs = drv.outputs or ["out"];
 
       commonAttrs =
-        { inherit (drv) name meta; inherit outputs; }
-        // lib.optionalAttrs (drv?system) { inherit (drv) system; }
+        { inherit (drv) name meta; inherit outputs;
+          ${if drv?system then "system" else null} = drv.system;
+        }
         // lib.optionalAttrs (drv._hydraAggregate or false) {
           _hydraAggregate = true;
           constituents = map hydraJob (lib.flatten drv.constituents);
