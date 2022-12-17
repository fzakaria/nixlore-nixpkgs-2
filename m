From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.go: mark broken
Date: Sat, 17 Dec 2022 12:37:30 +0000
Message-ID: <206528.patch.d9caff5c7d0d@nixpkgs.nixlore.dev>
In-Reply-To: <206528@nixpkgs.nixlore.dev>
References: <206528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206528/commits/d9caff5c7d0dc07c141598f5d5bbf2e312e4e83f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/binary.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 352e0e395206..4d0e4ca4c75f 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -37,4 +37,10 @@ stdenv.mkDerivation rec {
     ln -s $out/share/go/bin/go $out/bin/go
     runHook postInstall
   '';
+
+  # The official Go binary distribution does not provide a musl version.
+  # But `pkgsCross.musl64.go` can bootstrap a Go compiler by using glibc.
+  # Consider using `pkgsCross.musl64.go` instead of `pkgsMusl.go`.
+  # https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1355879744
+  meta.broken = stdenv.buildPlatform.isMusl;
 }
