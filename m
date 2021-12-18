From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bash: workaround error: attribute 'shellPackage' missing on darwin
Date: Sat, 18 Dec 2021 18:53:06 +0000
Message-ID: <151227.patch.12a07bed16ee@nixpkgs.nixlore.dev>
In-Reply-To: <151227@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227/commits/12a07bed16ee4dfe2fd4774adbfefc347fe4e809
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index 947ef86d4a79..3fac7c465ca8 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -91,11 +91,11 @@ stdenv.mkDerivation rec {
     rm -f $out/lib/bash/Makefile.inc
   '';
 
-  postFixup =
+  preFixup =
     if interactive
     then ''
       substituteInPlace "$out/bin/bashbug" \
-        --replace '${stdenv.shellPackage}/bin/sh' "$out/bin/sh"
+        --replace '/bin/sh' "$out/bin/sh"
     ''
     # most space is taken by locale data
     else ''
