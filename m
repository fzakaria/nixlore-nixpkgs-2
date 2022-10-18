From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix cc for pseudo-crosscompilation
Date: Tue, 18 Oct 2022 00:19:36 +0000
Message-ID: <196497.patch.f2a2931b6c25@nixpkgs.nixlore.dev>
In-Reply-To: <196497@nixpkgs.nixlore.dev>
References: <196497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196497/commits/f2a2931b6c25f43a389e6b17cb8a9992fae551c5
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to force nixpkgs to take cross-compilation pathways,
e.g. using pkgsCross.gnu64 on an x86_64-linux system.

This final stdenv stage is predicated on `crossSystem == localSystem`,
but in a pseudo-crosscompilation scenario, the binaries are still
targetPrefixed even though the cross and local systems are the same.
This results in a nonfunctional cc-wrapper, usually manifesting as
`configure: error: C compiler cannot create executables`

Thus, this condition should be based on `targetPrefix == ""`
to handle that edge case.
---
 pkgs/stdenv/linux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 03856d5c0711..8cde716bbe5d 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -456,7 +456,7 @@ in
         };
 
         gnumake = super.gnumake.override { inBootstrap = false; };
-      } // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
+      } // lib.optionalAttrs (super.stdenv.cc.targetPrefix == "") {
         # Need to get rid of these when cross-compiling.
         inherit (prevStage) binutils binutils-unwrapped;
         gcc = cc;
