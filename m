From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] openblas: add patch for CVE-2021-4048
Date: Sat, 13 Aug 2022 14:58:36 +0000
Message-ID: <186456.patch.aa5960c0a0f1@nixpkgs.nixlore.dev>
In-Reply-To: <186456@nixpkgs.nixlore.dev>
References: <186456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186456/commits/aa5960c0a0f1ed53e123487293878c44671a5a57
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using patch from upstream lapack because it's functionally identical
and comes in one part instead of 4
---
 .../libraries/science/math/openblas/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index fe7f088a4113..82657951a750 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -141,6 +141,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/xianyi/OpenBLAS/commit/6fe0f1fab9d6a7f46d71d37ebb210fbf56924fbc.diff";
       sha256 = "06gwh73k4sas1ap2fi3jvpifbjkys2vhmnbj4mzrsvj279ljsfdk";
     })
+    (fetchpatch {
+      name = "CVE-2021-4048.patch";
+      url = "https://github.com/Reference-LAPACK/lapack/commit/38f3eeee3108b18158409ca2a100e6fe03754781.patch";
+      sha256 = "146dcgflxfvnbhw098hbnwdg4x5n920g07d8rykzvrci1dqs3jkj";
+      stripLen = 1;
+      extraPrefix = "lapack-netlib/";
+    })
   ];
 
   inherit blas64;
