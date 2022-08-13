From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust.packages.prebuilt.cargo: don't wrap with rustc
Date: Sat, 13 Aug 2022 17:14:53 +0000
Message-ID: <186466.patch.2ac762ef8171@nixpkgs.nixlore.dev>
In-Reply-To: <186466@nixpkgs.nixlore.dev>
References: <186466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186466/commits/2ac762ef817117b6bf5a5cba69864119e1c548fe
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 6c3751cbb575..839f7a2ea1e0 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -82,9 +82,6 @@ rec {
       patchShebangs ./install.sh
       ./install.sh --prefix=$out \
         --components=cargo
-
-      wrapProgram "$out/bin/cargo" \
-        --suffix PATH : "${rustc}/bin"
     '';
   };
 }
