From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update maintainers/scripts/instantiate-constitutents.sh
Date: Thu, 16 Mar 2023 20:45:48 +0000
Message-ID: <221540.patch.20d0901eae17@nixpkgs.nixlore.dev>
In-Reply-To: <221540@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540/commits/20d0901eae17c6ad3f9025fac2b53a8644065fd4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 maintainers/scripts/instantiate-constitutents.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
index f452855c2ddf..2cea9d4a1a30 100755
--- a/maintainers/scripts/instantiate-constitutents.sh
+++ b/maintainers/scripts/instantiate-constitutents.sh
@@ -34,7 +34,7 @@ echo "default: build"
 ATTRS=$(nix eval --raw --impure --expr "let lib = import <nixpkgs/lib>; in lib.concatStringsSep \"\\n\" (with import $IMPORT {$ARGS}; $TOPLEVEL_ATTR.constituents)")
 for ATTR in $ATTRS; do
     cat << EOF
-$DEST/$ATTR:; @nix-instantiate --expr '(import $IMPORT {$ARGS}).$ATTR' --add-root $DEST/$ATTR
+$DEST/$ATTR:; @nix-instantiate --expr '(import '${IMPORT@Q}' {'${ARGS@Q}'}).'${ATTR@Q} --add-root $DEST/$ATTR
 drvs: $DEST/$ATTR
 build: $DEST/$ATTR
 DRVS += $DEST/$ATTR
