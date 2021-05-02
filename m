From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] texlive: expose executes and postactions in passthru
Date: Sun, 02 May 2021 13:32:24 +0000
Message-ID: <121511.patch.35cb41ffb23e@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/35cb41ffb23e74d3cbc05db565158da34fd01f5f
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 140fde77899e..a119119d7aad 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -134,6 +134,10 @@ let
 
       passthru = {
         inherit pname tlType version src;
+      } // lib.optionalAttrs (tlpkgV ? executes) {
+        inherit (tlpkgV) executes;
+      } // lib.optionalAttrs (tlpkgV ? postactions) {
+        inherit (tlpkgV) postactions;
       };
 
       unpackCmd = file: ''
