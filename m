From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] texlive.combine: link TEXMFDIST in $out/share for backward compatibility (#234025)
Date: Sat, 27 Nov 2021 02:37:57 +0000
Message-ID: <147559.patch.f50a0e526579@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559/commits/f50a0e5265794b4bb6e0dc2893bb49c8c41f6583
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d6e2420a257d1f898709ea1cb133377e2d6ec19)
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
