From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-initrd: fix reproducibility problems with hard links
Date: Sat, 29 Jan 2022 05:04:52 +0000
Message-ID: <157235.patch.59f6baf8747c@nixpkgs.nixlore.dev>
In-Reply-To: <157235@nixpkgs.nixlore.dev>
References: <157235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157235/commits/59f6baf8747c08f566a0ee9a09e77e2432307a2f
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/make-initrd.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 70884741af3a..0a87d643546a 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -31,7 +31,7 @@ storePaths=$(perl $pathsFromGraph closure-*)
 
 # Paths in cpio archives *must* be relative, otherwise the kernel
 # won't unpack 'em.
-(cd root && cp -prd --parents $storePaths .)
+(cd root && cp -prP --parents $storePaths .)
 
 
 # Put the closure in a gzipped cpio archive.
