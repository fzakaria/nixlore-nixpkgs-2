From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update lib/systems/parse.nix
Date: Tue, 17 Jan 2023 09:47:34 +0000
Message-ID: <211213.patch.64e845e2012f@nixpkgs.nixlore.dev>
In-Reply-To: <211213@nixpkgs.nixlore.dev>
References: <211213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211213/commits/64e845e2012f2400fc2f6a72445eb73319249e96
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <wolfgangwalther@users.noreply.github.com>
---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 9001a6042b6d..e06e4a157503 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -413,7 +413,7 @@ rec {
   mkSkeletonFromList = l: {
     "1" = if elemAt l 0 == "avr"
       then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
-      else throw "system string '${lib.concatStringsSep "-" l}' with 1 components is ambiguous";
+      else throw "system string '${lib.concatStringsSep "-" l}' with 1 component is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
         then { cpu = elemAt l 0;                      kernel = "windows";  abi = "cygnus";   }
