From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/doc: set meta generator for html manuals properly
Date: Tue, 13 Jun 2023 12:41:51 +0000
Message-ID: <237557.patch.6fcb6eee774e@nixpkgs.nixlore.dev>
In-Reply-To: <237557@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557/commits/6fcb6eee774e3e5cc9b49f1b6a081ad5f992f5d2
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we no longer have to look like docbook-xslt generates our manuals
exclusively, so let's put something useful in there instead.
---
 nixos/doc/manual/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 03f0d26fdf93..40af4c1fa0b0 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -103,12 +103,10 @@ in rec {
 
       ${prepareManualFromMD}
 
-      # TODO generator is set like this because the docbook/md manual compare workflow will
-      # trigger if it's different
       nixos-render-docs -j $NIX_BUILD_CORES manual html \
         --manpage-urls ${manpageUrls} \
         --revision ${lib.escapeShellArg revision} \
-        --generator "DocBook XSL Stylesheets V${docbook_xsl_ns.version}" \
+        --generator "nixos-render-docs ${lib.version}" \
         --stylesheet style.css \
         --stylesheet overrides.css \
         --stylesheet highlightjs/mono-blue.css \
