From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bsdiff: add patch to default.nix
Date: Sun, 21 Nov 2021 12:16:16 +0000
Message-ID: <146866.patch.20a73840e27c@nixpkgs.nixlore.dev>
In-Reply-To: <146866@nixpkgs.nixlore.dev>
References: <146866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146866/commits/20a73840e27c00f18767ad52440d94d12a0ed5bc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47a9d5e419a32c41b0e0e3d650acdf312372a7b3)
---
 pkgs/tools/compression/bsdiff/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
index 8f7fd84b7a34..15180d93b41e 100644
--- a/pkgs/tools/compression/bsdiff/default.nix
+++ b/pkgs/tools/compression/bsdiff/default.nix
@@ -27,10 +27,7 @@ stdenv.mkDerivation rec {
       url = "https://sources.debian.org/data/main/b/bsdiff/4.3-22/debian/patches/32-bug-632585-use-int32_t-instead-off_t-for-file-size.patch";
       sha256 = "sha256-SooFnFK4uKNXvXQb/LEcH8GocnRtkryExI4b3BZTsAY=";
     })
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/b/bsdiff/4.3-22/debian/patches/33-CVE-2020-14315.patch";
-      sha256 = "sha256-eHu0ulZ4dneIju3GuffzvbpI0Hk2eDpovEUjmrHDk9U=";
-    })
+    ./CVE-2020-14315.patch
     ./include-systypes.patch
   ];
 
