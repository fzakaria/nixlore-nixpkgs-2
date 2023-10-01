From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bootstrap-tools-cross: Add a note about what should be here
Date: Sun, 01 Oct 2023 20:55:03 +0000
Message-ID: <258476.patch.0848edf7a091@nixpkgs.nixlore.dev>
In-Reply-To: <258476@nixpkgs.nixlore.dev>
References: <258476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258476/commits/0848edf7a091235297aacb6de04677c1d70de1c4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 1aebb898b64f..b5e1b6c7a471 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -12,7 +12,9 @@ let
     pkgs = releaseLib.pkgsForCross crossSystem system;
   };
 in lib.mapAttrs (n: make) (with lib.systems.examples; {
-  # Sort following the sorting in `pkgs/stdenv/linux/default.nix` `bootstrapFiles` argument.
+  # NOTE: Only add platforms for which there are files in `./bootstrap-files`.
+  # Sort following the sorting in `./default.nix` `bootstrapFiles` argument.
+
   armv5tel   = sheevaplug;
   armv6l     = raspberryPi;
   armv7l     = armv7l-hf-multiplatform;
