From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samtools: Fix cross-compilation
Date: Sun, 24 Jul 2022 15:23:48 +0000
Message-ID: <182705.patch.5877d8e072d3@nixpkgs.nixlore.dev>
In-Reply-To: <182705@nixpkgs.nixlore.dev>
References: <182705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182705/commits/5877d8e072d382ec5da6d83219e52df0a90f9f52
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests require bgzip which comes from the htslib package.

This did not cause problems prior to
41485e7337baca768dc542c553a9d66030df7b33 as tests were not run in
cross-compilation.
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
