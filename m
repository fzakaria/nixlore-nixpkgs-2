From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build of prusa-slicer 2.4.2 with boost 1.79
Date: Wed, 22 Jun 2022 14:27:53 +0000
Message-ID: <178578.patch.2cf0b97eed35@nixpkgs.nixlore.dev>
In-Reply-To: <178578@nixpkgs.nixlore.dev>
References: <178578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178578/commits/2cf0b97eed352de100c2ffe2351ce51e05ce2cc5
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 1488538cc55e..5025cf860417 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -58,6 +58,16 @@ in stdenv.mkDerivation rec {
       url = "https://github.com/prusa3d/PrusaSlicer/commit/76f4d6fa98bda633694b30a6e16d58665a634680.patch";
       sha256 = "1r806ycp704ckwzgrw1940hh1l6fpz0k1ww3p37jdk6mygv53nv6";
     })
+
+    # Both needed for https://github.com/prusa3d/PrusaSlicer/issues/8238
+    (fetchpatch {
+      url = "https://github.com/prusa3d/PrusaSlicer/commit/408e56f0390f20aaf793e0aa0c70c4d9544401d4.patch";
+      sha256 = "sha256:0vyxhzgvpma35mkrghlywmqwqbny55k9y3xcrmn2wqrpn660ycdz";
+    })
+    (fetchpatch {
+      url = "https://github.com/prusa3d/PrusaSlicer/commit/926ae0471800abd1e5335e251a5934570eb8f6ff.patch";
+      sha256 = "sha256:0vagamb2sj3ysp6692wa85fqg3cqm7zagyxscdba2646nywj00dl";
+    })
   ];
 
   doCheck = true;
