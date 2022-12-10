From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.generators.toPretty: Add attribute name to error context
Date: Sat, 10 Dec 2022 22:24:56 +0000
Message-ID: <205563.patch.1a44080088c3@nixpkgs.nixlore.dev>
In-Reply-To: <205563@nixpkgs.nixlore.dev>
References: <205563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205563/commits/1a44080088c3a4384da7e4529928f7a0a7b1aa4e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index c0fe69389e00..4c9c2d1e9869 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -342,7 +342,10 @@ rec {
       else "{" + introSpace
           + libStr.concatStringsSep introSpace (libAttr.mapAttrsToList
               (name: value:
-                "${libStr.escapeNixIdentifier name} = ${go (indent + "  ") value};") v)
+                "${libStr.escapeNixIdentifier name} = ${
+                  builtins.addErrorContext "while evaluating an attribute `${name}`"
+                    (go (indent + "  ") value)
+                };") v)
         + outroSpace + "}"
     else abort "generators.toPretty: should never happen (v = ${v})";
   in go "";
