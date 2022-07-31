From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: disable multibitDepthSupport on riscv
Date: Sun, 31 Jul 2022 21:30:51 +0000
Message-ID: <184346.patch.44035b93235a@nixpkgs.nixlore.dev>
In-Reply-To: <184346@nixpkgs.nixlore.dev>
References: <184346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184346/commits/44035b93235a72c4b1d758b2310a3456ad509096
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 20c56f4d9037..a3a975616ca2 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -10,7 +10,7 @@
 , numactl
 
 # Multi bit-depth support (8bit+10bit+12bit):
-, multibitdepthSupport ? (stdenv.is64bit && !(stdenv.isAarch64 && stdenv.isLinux))
+, multibitdepthSupport ? (stdenv.is64bit && !(stdenv.isAarch64 && stdenv.isLinux) && !(stdenv.hostPlatform.isRiscV && stdenv.isLinux))
 
 # Other options:
 , cliSupport ? true # Build standalone CLI application
