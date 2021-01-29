From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swift: mark as insecure
Date: Fri, 29 Jan 2021 22:06:28 +0000
Message-ID: <111211.patch.26cde7b2d323@nixpkgs.nixlore.dev>
In-Reply-To: <111211@nixpkgs.nixlore.dev>
References: <111211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111211/commits/26cde7b2d32348ba4b16455f53a4b9cce750610a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index 26e9f2b87e1a..0885a2a40088 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -332,5 +332,8 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     badPlatforms = platforms.i686;
     broken = stdenv.isAarch64; # 2018-09-04, never built on Hydra
+    knownVulnerabilities = [
+      "CVE-2020-9861"
+    ];
   };
 }
