From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/modules: Allow options to be coerced to a string for convenience
Date: Thu, 03 Sep 2020 14:21:17 +0000
Message-ID: <97023.patch.1e6a84b7af71@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023/commits/1e6a84b7af71f579f2467619f504d1cfe43bb3e9
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1902db5c6167..9ff8f4701bb3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -665,6 +665,8 @@ rec {
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
         inherit (res) isDefined;
+        # This allows options to be correctly displayed using `${options.path.to.it}`
+        __toString = _: showOption loc;
       };
 
   # Merge definitions of a value of a given type.
