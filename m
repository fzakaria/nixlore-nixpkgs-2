From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] colima: make lima derivation configurable
Date: Fri, 27 Jan 2023 16:18:45 +0000
Message-ID: <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
In-Reply-To: <212980@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980/commits/06a3791603d04bd5ca76ff72b40a405e6db291e0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/virtualization/colima/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 4654b4b56ab4..e49c2a659121 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -9,12 +9,11 @@
 , qemu
 , testers
 , colima
+  # use lima-bin on darwin to support native macOS virtualization
+  # https://github.com/NixOS/nixpkgs/pull/209171
+, lima-drv ? if stdenv.isDarwin then lima-bin else lima
 }:
 
-# use lima-bin on darwin to support native macOS virtualization
-# https://github.com/NixOS/nixpkgs/pull/209171
-let lima-drv = if stdenv.isDarwin then lima-bin else lima;
-in
 buildGoModule rec {
   pname = "colima";
   version = "0.5.2";
