From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: fix CVE-2023-29383
Date: Thu, 25 May 2023 05:46:22 +0000
Message-ID: <233924.patch.6205c728a627@nixpkgs.nixlore.dev>
In-Reply-To: <233924@nixpkgs.nixlore.dev>
References: <233924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233924/commits/6205c728a627dfba083450bc6eac2d48e0d36509
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/os-specific/linux/shadow/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
index f0e2c281aa56..7794acd453c0 100644
--- a/pkgs/os-specific/linux/shadow/default.nix
+++ b/pkgs/os-specific/linux/shadow/default.nix
@@ -51,6 +51,16 @@ stdenv.mkDerivation rec {
       url = "https://github.com/shadow-maint/shadow/commit/a281f241b592aec636d1b93a99e764499d68c7ef.patch";
       sha256 = "sha256-GJWg/8ggTnrbIgjI+HYa26DdVbjTHTk/IHhy7GU9G5w=";
     })
+    # CVE-2023-29383 (initial patch: https://github.com/shadow-maint/shadow/pull/687)
+    (fetchpatch {
+      url = "https://github.com/shadow-maint/shadow/commit/e5905c4b84d4fb90aefcd96ee618411ebfac663d.patch";
+      sha256 = "sha256-OV9S+nBy5kPqrsjxiL5/a/KAhLoCDqlERtiwgTn1568=";
+    })
+    # CVE-2023-29383 (fix to PR#687: https://github.com/shadow-maint/shadow/pull/695)
+    (fetchpatch {
+      url = "https://github.com/shadow-maint/shadow/commit/2eaea70111f65b16d55998386e4ceb4273c19eb4.patch";
+      sha256 = "sha256-4cr/Ft64A8d/KGSSbmPKJUOtY8oBjUBn/DUfD/9MrgU=";
+    })
   ];
 
   # The nix daemon often forbids even creating set[ug]id files.
