From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] note that `unionOfDisjoint` is commutative, unlike //
Date: Sat, 01 Oct 2022 14:50:52 +0000
Message-ID: <193918.patch.99da19387705@nixpkgs.nixlore.dev>
In-Reply-To: <193918@nixpkgs.nixlore.dev>
References: <193918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193918/commits/99da19387705b90647741f020ad2f835e6c8056b
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 6c666ea375e5..31dc27969cc0 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -624,7 +624,8 @@ rec {
 
   /* `unionOfDisjoint x y` is equal to `x // y // z` where the
      attrnames in `z` are the intersection of the attrnames in `x` and
-     `y`, and all values `assert` with an error message */
+     `y`, and all values `assert` with an error message.  This
+      operator is commutative, unlike (//). */
   unionOfDisjoint = x: y:
     x // (mapAttrs
       (name: val:
