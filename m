From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grim: disable -Werror so compiler updates can't break the build
Date: Sat, 08 Oct 2022 11:45:25 +0000
Message-ID: <195080.patch.ffd9fc281188@nixpkgs.nixlore.dev>
In-Reply-To: <195080@nixpkgs.nixlore.dev>
References: <195080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195080/commits/ffd9fc281188d873dac77049d271372365876b83
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grim/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
index 09b84289c90a..861e2e170e06 100644
--- a/pkgs/tools/graphics/grim/default.nix
+++ b/pkgs/tools/graphics/grim/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-lwJn1Lysv1qLauqmrduUlzdoKUrUM5uBjv+dWSsrM6w=";
   };
 
+  mesonFlags = [
+    "-Dwerror=false"
+  ];
+
   patches = [
     # Fixes build on 32bit platforms. Patch is upstream, but unreleased
     (fetchpatch {
