From: "Liji Yu" <liji@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Thu, 04 Nov 2021 22:46:43 +0000
Message-ID: <144668.patch.93c293ed21ac@nixpkgs.nixlore.dev>
In-Reply-To: <144668@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668/commits/93c293ed21acc2cc4befbc6c9120ebf35ca01450
X-GitHub-Login: liji-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/perceptualdiff/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
index 454352986edf..f2281bc5d35f 100644
--- a/pkgs/tools/graphics/perceptualdiff/default.nix
+++ b/pkgs/tools/graphics/perceptualdiff/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/myint/perceptualdiff";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ uri-canva ];
-    platforms = platforms.x86;
+    platforms = platforms.unix;
+    broken = stdenv.hostPlatform.system == "aarch64-darwin";
   };
 }
