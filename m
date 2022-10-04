From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powershell: fix maintainer script
Date: Tue, 04 Oct 2022 22:39:04 +0000
Message-ID: <194506.patch.ffad30f1f5e6@nixpkgs.nixlore.dev>
In-Reply-To: <194506@nixpkgs.nixlore.dev>
References: <194506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194506/commits/ffad30f1f5e602d8e917a9e3143944f708f88ce5
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/powershell/getHashes.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/powershell/getHashes.sh b/pkgs/shells/powershell/getHashes.sh
index 4453d0703f12..372d99f1c4bb 100755
--- a/pkgs/shells/powershell/getHashes.sh
+++ b/pkgs/shells/powershell/getHashes.sh
@@ -13,7 +13,7 @@ allOutput=""
 dlDest=$(mktemp)
 exDest=$(mktemp -d)
 
-trap 'rm $dlDest; rm -r $exDest' EXIT
+#trap 'rm $dlDest; rm -r $exDest' EXIT
 
 for plat in osx linux; do
     for arch in x64 arm64; do
@@ -30,6 +30,8 @@ variant: $plat $arch
 hash: $hash
 "
 
+        rm $exDest/*
+
     done
 done
 
