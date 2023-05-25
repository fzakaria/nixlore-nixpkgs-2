From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.combine: link TEXMFDIST in $out/share for backward compatibility
Date: Thu, 25 May 2023 16:47:52 +0000
Message-ID: <234025.patch.1fc784dd7543@nixpkgs.nixlore.dev>
In-Reply-To: <234025@nixpkgs.nixlore.dev>
References: <234025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234025/commits/1fc784dd754367f38b8f10aa4174139dbc7c4d9f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 030bb8d3edf5f23222154a7eadb52f30f5de43e7)
---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 71c81a43ef39..008b519cd830 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -339,6 +339,10 @@ in (buildEnv {
   # and other non-deterministic diagnostics.
   ''
     find "$TEXMFSYSVAR"/web2c -name '*.log' -delete
+  '' +
+  # link TEXMFDIST in $out/share for backward compatibility
+  ''
+    ln -s "$TEXMFDIST" "$out"/share/texmf
   ''
   ;
 }).overrideAttrs (_: { allowSubstitutes = true; })
