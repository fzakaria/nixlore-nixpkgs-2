From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 28 Jun 2021 12:08:18 +0000
Message-ID: <128498.patch.59816778ad66@nixpkgs.nixlore.dev>
In-Reply-To: <128498@nixpkgs.nixlore.dev>
References: <128498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128498/commits/59816778ad66d7d7e9c3a153201b3d1eaf556cdc
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
index 63001d244274..9bcc2ee3b467 100644
--- a/pkgs/applications/blockchains/chia/default.nix
+++ b/pkgs/applications/blockchains/chia/default.nix
@@ -65,14 +65,13 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postPatch = ''
-        # tweak version requirements to what's available in Nixpkgs
+    # tweak version requirements to what's available in Nixpkgs
     substituteInPlace setup.py \
-    --replace "aiohttp==3.7.4" "aiohttp>=3.7.4" \
-    --replace "sortedcontainers==2.3.0" "sortedcontainers>=2.3.0" \
-    --replace "click==7.1.2" "click>=7.1.2" \
-    --replace "clvm_rs==0.1.7" "clvm_rs>=0.1.7" \
-    --replace "clvm==0.9.6" "clvm>=0.9.6" \
-    #
+      --replace "aiohttp==3.7.4" "aiohttp>=3.7.4" \
+      --replace "sortedcontainers==2.3.0" "sortedcontainers>=2.3.0" \
+      --replace "click==7.1.2" "click>=7.1.2" \
+      --replace "clvm_rs==0.1.7" "clvm_rs>=0.1.7" \
+      --replace "clvm==0.9.6" "clvm>=0.9.6" \
   '';
 
   preCheck = ''
