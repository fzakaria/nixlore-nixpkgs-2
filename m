From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/fixed-points: add recursiveExtends
Date: Tue, 24 Nov 2020 23:12:33 +0000
Message-ID: <104817.patch.7f84a6443b27@nixpkgs.nixlore.dev>
In-Reply-To: <104817@nixpkgs.nixlore.dev>
References: <104817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104817/commits/7f84a6443b27d9662b142843bd123fb49725ed72
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index f998bc74e1db..6429e77e23ff 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -68,6 +68,24 @@ rec {
   #
   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
 
+  # Similar to the function `extends`, but the attrs are merged recursively
+  #
+  #     f = self: { foo.bar = "fizz"; }
+  #     g = self: super: { foo.baq = super.foo.bar + "buzz"; }
+  #
+  #     nix-repl> fix (recursiveExtends g f)
+  #     { foo = {
+  #         baq = "fizzbuzz"; # created from "g"
+  #         bar = "fizz";     # still remains from the initial attr set in "f"
+  #       };
+  #     }
+  #
+  # Caution should be used when applying this function, as recursing deeply into attrs
+  # is much more expensive than overriding top-level attrs with //.
+  #
+  #   Type: recursiveExtends :: AttrSet a => (a -> a -> a) -> (a -> a) -> (a -> a)
+  recursiveExtends = f: rattrs: self: let super = rattrs self; in lib.recursiveUpdate super (f self super);
+
   # Compose two extending functions of the type expected by 'extends'
   # into one where changes made in the first are available in the
   # 'super' of the second
