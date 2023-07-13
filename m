From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] delly: enable openmp
Date: Thu, 13 Jul 2023 15:37:44 +0000
Message-ID: <243295.patch.7cec88e50f4c@nixpkgs.nixlore.dev>
In-Reply-To: <243295@nixpkgs.nixlore.dev>
References: <243295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243295/commits/7cec88e50f4cea409c13c05eed63ae6f9cd7839b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/delly/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
index 2cde00036604..92eda1d1dd13 100644
--- a/pkgs/applications/science/biology/delly/default.nix
+++ b/pkgs/applications/science/biology/delly/default.nix
@@ -4,6 +4,7 @@
 , boost
 , bzip2
 , htslib
+, llvmPackages
 , xz
 , zlib
 , delly
@@ -27,10 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
     htslib
     xz
     zlib
-  ];
+  ] ++ lib.optional stdenv.isDarwin llvmPackages.openmp;
 
   makeFlags = [
     "EBROOTHTSLIB=${htslib}"
+    "PARALLEL=1"
   ];
 
   installPhase = ''
