From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/swego/default.nix
Date: Fri, 01 Jan 2021 08:52:41 +0000
Message-ID: <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
In-Reply-To: <108106@nixpkgs.nixlore.dev>
References: <108106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108106/commits/79a93b5bb5893006f670ad1f4b318196f15d5bbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/swego/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/swego/default.nix b/pkgs/servers/swego/default.nix
index c62a12de13f0..4c7c9d764503 100644
--- a/pkgs/servers/swego/default.nix
+++ b/pkgs/servers/swego/default.nix
@@ -30,7 +30,8 @@ buildGoModule rec {
     homepage = "https://github.com/nodauf/Swego";
     license = with licenses; [ gpl2Only ];
     maintainers = with maintainers; [ fab ];
-    # There is an issue with darwin
+    # darwin crashes with:
+    # src/controllers/parsingArgs.go:130:4: undefined: PrintEmbeddedFiles
     broken = stdenv.isDarwin;
   };
 }
