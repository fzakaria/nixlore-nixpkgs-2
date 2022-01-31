From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] biblatex-check: 1.0.0 -> 1.0.1 (official, patches incl)
Date: Mon, 31 Jan 2022 22:18:34 +0000
Message-ID: <157597.patch.b4346e1e2379@nixpkgs.nixlore.dev>
In-Reply-To: <157597@nixpkgs.nixlore.dev>
References: <157597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157597/commits/b4346e1e23793cdb3bbe6e94ce19752160acfb5c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/biblatex-check/default.nix      | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/typesetting/biblatex-check/default.nix b/pkgs/tools/typesetting/biblatex-check/default.nix
index 7725e75c27a2..005087087175 100644
--- a/pkgs/tools/typesetting/biblatex-check/default.nix
+++ b/pkgs/tools/typesetting/biblatex-check/default.nix
@@ -2,30 +2,17 @@
 
 stdenv.mkDerivation rec {
   pname = "biblatex-check";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Pezmc";
     repo = "BibLatex-Check";
     rev = "v${version}";
-    sha256 = "sha256-SNftPSwkG8mOddwHJCguyPPOjQ3/tBYFsEUbr0Z7cuk=";
+    sha256 = "sha256-Pe6Ume7vH8WJG2EqOw31g3VYilfFsDBmNHtHcUXxqf0=";
   };
 
   buildInputs = [ python3 ];
 
-  patches = [
-    # Merged, but not in tagged release yet
-    (fetchpatch {
-      url = "https://github.com/Pezmc/BibLatex-Check/pull/55.patch";
-      sha256 = "sha256-W2CpYAGrWVYALe55H7Q2GtGiN+6EGU2Y3wLldFo+BAY=";
-    })
-    # Submitted
-    (fetchpatch {
-      url = "https://github.com/Pezmc/BibLatex-Check/pull/56.patch";
-      sha256 = "sha256-Xp/8HZHZMjgyl66GlLBNFslo8fVXgUE+VNvy2XHwQC8=";
-    })
-  ];
-
   strictDeps = true;
 
   installPhase = ''
