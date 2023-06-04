From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfc: mark as broken on aarch64-linux
Date: Sun, 04 Jun 2023 20:16:58 +0000
Message-ID: <235966.patch.c747474697d9@nixpkgs.nixlore.dev>
In-Reply-To: <235966@nixpkgs.nixlore.dev>
References: <235966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235966/commits/c747474697d9deb5d823a0763e5c57c75e7a4bba
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bfc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/bfc/default.nix b/pkgs/development/compilers/bfc/default.nix
index e2d82fef9d0c..10c868c19ac5 100644
--- a/pkgs/development/compilers/bfc/default.nix
+++ b/pkgs/development/compilers/bfc/default.nix
@@ -5,6 +5,7 @@
 , libxml2
 , ncurses
 , zlib
+, stdenv
 }:
 
 rustPlatform.buildRustPackage {
@@ -38,5 +39,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://bfc.wilfred.me.uk";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ figsoda ];
+    broken = stdenv.isAarch64 && stdenv.isLinux;
   };
 }
