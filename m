From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samtools: Fix cross-compilation
Date: Tue, 02 Aug 2022 21:26:05 +0000
Message-ID: <184900.patch.ec24d988f678@nixpkgs.nixlore.dev>
In-Reply-To: <184900@nixpkgs.nixlore.dev>
References: <184900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184900/commits/ec24d988f678f3636da709929f34844bba137cdc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests require bgzip which comes from the htslib package.

This did not cause problems prior to
41485e7337baca768dc542c553a9d66030df7b33 as tests were not run in
cross-compilation.

(cherry picked from commit 5877d8e072d382ec5da6d83219e52df0a90f9f52)
---
 pkgs/applications/science/biology/samtools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
index ec61e0bd7ce4..29ba667b0552 100644
--- a/pkgs/applications/science/biology/samtools/default.nix
+++ b/pkgs/applications/science/biology/samtools/default.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # tests require `bgzip` from the htslib package
+  checkInputs = [ htslib ];
+
   nativeBuildInputs = [ perl ];
 
   buildInputs = [ zlib ncurses htslib ];
