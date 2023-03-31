From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blahtexml: 0.9+date=2020-05-16 -> 1.0
Date: Fri, 31 Mar 2023 17:53:23 +0000
Message-ID: <224103.patch.948a15629162@nixpkgs.nixlore.dev>
In-Reply-To: <224103@nixpkgs.nixlore.dev>
References: <224103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224103/commits/948a15629162918d446f625e155f0b3017c1b675
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/blahtexml/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
index 039b11a6746f..c71e983c5633 100644
--- a/pkgs/tools/typesetting/tex/blahtexml/default.nix
+++ b/pkgs/tools/typesetting/tex/blahtexml/default.nix
@@ -1,19 +1,19 @@
 { fetchFromGitHub, lib, stdenv, libiconv, texlive, xercesc }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "blahtexml";
-  version = "0.9+date=2020-05-16";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "gvanas";
     repo = "blahtexml";
-    rev = "92f2c5ff1f2b00a541b2222facc51ec72e5f6559";
-    hash = "sha256-ts+2gWsp7+rQu1US2/qEdbttB2Ps12efTSrcioZYsmE=";
+    rev = "v${version}";
+    hash = "sha256-DL5DyfARHHbwWBVHSa/VwHzNaAx/v7EDdnw1GLOk+y0=";
   };
 
   outputs = [ "out" "doc" ];
 
-  nativeBuildInputs = [ texlive.combined.scheme-full ];
+  nativeBuildInputs = [ texlive.combined.scheme-full ]; # scheme-full needed for ucs package
   buildInputs = [ xercesc ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   buildFlags =
