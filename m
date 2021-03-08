From: "Cyril Cohen" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/build-support/coq/default.nix
Date: Mon, 08 Mar 2021 16:55:52 +0000
Message-ID: <115427.patch.c9c86c9ec5c2@nixpkgs.nixlore.dev>
In-Reply-To: <115427@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427/commits/c9c86c9ec5c2f928a31099ceff3197fecbb3b95f
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/build-support/coq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
index 94bb2c7243fa..03922303ee34 100644
--- a/pkgs/build-support/coq/default.nix
+++ b/pkgs/build-support/coq/default.nix
@@ -91,10 +91,12 @@ stdenv.mkDerivation (removeAttrs ({
 })
 // (optionalAttrs useDune2 {
   installPhase = ''
+    runHook preInstall
     dune install --prefix=$out
     mv $out/lib/coq $out/lib/TEMPORARY
     mkdir $out/lib/coq/
     mv $out/lib/TEMPORARY $out/lib/coq/${coq.coq-version}
+    runHook postInstall
   '';
 })
 // (optionalAttrs (args?useMelquiondRemake) rec {
