From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Implement @ckiee's recommendation https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1131500670
Date: Thu, 19 May 2022 03:21:37 +0000
Message-ID: <173568.patch.61d0c9f52f9f@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568/commits/61d0c9f52f9f026d7919761c2d96e415efcf2792
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 7cce5178b451..6be39ef196e3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -398,7 +398,7 @@ rec {
     listOf = elemType: mkOptionType rec {
       name = "listOf";
       description = "list of ${elemType.description}s";
-      check = v: isList v && all (elemType.check) v;
+      check = v: isList v && all (e: elemType.check e || e ? _type ) v;
       merge = loc: defs:
         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
           imap1 (m: def':
