From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jhead: add patch for CVE-2022-28550
Date: Sat, 19 Aug 2023 10:48:41 +0000
Message-ID: <250164.patch.ece74e992f8c@nixpkgs.nixlore.dev>
In-Reply-To: <250164@nixpkgs.nixlore.dev>
References: <250164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250164/commits/ece74e992f8c4eca32721281813fb3a28dd4d904
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/jhead/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/graphics/jhead/default.nix b/pkgs/tools/graphics/jhead/default.nix
index 4fe1d30ed776..d15d53927453 100644
--- a/pkgs/tools/graphics/jhead/default.nix
+++ b/pkgs/tools/graphics/jhead/default.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/joachim-reichel/jhead/commit/65de38cb68747c6f8397608b56b58ce15271a1fe.patch";
       sha256 = "sha256-xf0d2hxW4rVZwffrYJVVFQ3cDMOcPoGbCdrrQKxf16M=";
     })
+
+    (fetchpatch {
+      name = "CVE-2022-28550.patch";
+      url = "https://github.com/Matthias-Wandel/jhead/commit/9688daa7de7eb7bdc6b2223c33eb9ccc2f668b88.patch";
+      sha256 = "sha256-VKtPVyqhMcdl3OmKUshfnZjHl2YMj3C1YVhnyWKyJiI=";
+    })
   ];
 
   buildInputs = [ libjpeg ];
