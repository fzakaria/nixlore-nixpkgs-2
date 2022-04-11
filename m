From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] types.listOf: actually validate the contents
Date: Mon, 11 Apr 2022 17:22:42 +0000
Message-ID: <168295.patch.773c069e97fe@nixpkgs.nixlore.dev>
In-Reply-To: <168295@nixpkgs.nixlore.dev>
References: <168295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168295/commits/773c069e97fe99b7635868b19738e309b34f445d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5c4b96310617..b871b0f4080f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -398,7 +398,7 @@ rec {
     listOf = elemType: mkOptionType rec {
       name = "listOf";
       description = "list of ${elemType.description}s";
-      check = isList;
+      check = x: isList x && all elemType.check x;
       merge = loc: defs:
         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
           imap1 (m: def':
