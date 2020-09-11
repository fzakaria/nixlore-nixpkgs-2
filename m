From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: add .redist, auto-fill .free and .redist, add .redist for some licenses
Date: Fri, 11 Sep 2020 16:15:14 +0000
Message-ID: <97789.patch.757114563651@nixpkgs.nixlore.dev>
In-Reply-To: <97789@nixpkgs.nixlore.dev>
References: <97789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97789/commits/75711456365165c8c8552a38be4b0584c542a89c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8492cf2495b4..d77c950ec99a 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -7,7 +7,7 @@ let
 
 in
 
-lib.mapAttrs (n: v: v // { shortName = n; }) {
+lib.mapAttrs (n: v: v // { shortName = n; free = if v ? free then v.free else true; redist = if v ? redist then v.redist else if v ? free then v.free else true; }) {
   /* License identifiers from spdx.org where possible.
    * If you cannot find your license here, then look for a similar license or
    * add it to this list. The URL mentioned above is a good source for inspiration.
@@ -710,12 +710,13 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
   unfreeRedistributable = {
     fullName = "Unfree redistributable";
     free = false;
+    redist = true;
   };
 
   unfreeRedistributableFirmware = {
     fullName = "Unfree redistributable firmware";
-    # Note: we currently consider these "free" for inclusion in the
-    # channel and NixOS images.
+    free = false;
+    redist = true;
   };
 
   unicode-dfs-2016 = spdx {
