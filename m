From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzip: use hiPrio to avoid clashes with ncompress, see https://github.com/NixOS/nixpkgs/issues/141270
Date: Mon, 11 Oct 2021 17:00:51 +0000
Message-ID: <141275.patch.c5fd33229e25@nixpkgs.nixlore.dev>
In-Reply-To: <141275@nixpkgs.nixlore.dev>
References: <141275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141275/commits/c5fd33229e2571491a3a947ec7e256d42034155a
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bd2c55fc7e3..a4a449b36bd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5957,7 +5957,8 @@ with pkgs;
 
   gvproxy = callPackage ../tools/networking/gvproxy { };
 
-  gzip = callPackage ../tools/compression/gzip { };
+  gzip = hiPrio (callPackage ../tools/compression/gzip { });
+  # hiPrio for collisions with ncompress (zcat)
 
   gzrt = callPackage ../tools/compression/gzrt { };
 
