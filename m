From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: mark as insecure
Date: Sun, 31 Jan 2021 13:11:04 +0000
Message-ID: <111466.patch.6a6fbcb0422b@nixpkgs.nixlore.dev>
In-Reply-To: <111466@nixpkgs.nixlore.dev>
References: <111466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111466/commits/6a6fbcb0422b3efb896d7d9a0889199685ef1c6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26cde7b2d32348ba4b16455f53a4b9cce750610a)
---
 pkgs/development/compilers/swift/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index c4144532c583..70dbaa9dbf75 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -328,5 +328,8 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     badPlatforms = platforms.i686;
     broken = stdenv.isAarch64; # 2018-09-04, never built on Hydra
+    knownVulnerabilities = [
+      "CVE-2020-9861"
+    ];
   };
 }
