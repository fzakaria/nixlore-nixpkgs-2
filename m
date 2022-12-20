From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] rocfft: add rocrand to fix tests/benchmarks
Date: Tue, 20 Dec 2022 11:42:02 +0000
Message-ID: <206995.patch.455692aad385@nixpkgs.nixlore.dev>
In-Reply-To: <206995@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995/commits/455692aad38561f42ccc9d593f78f0cccd4b2350
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocfft/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
index c89d08a82a1e..86e2cac004e9 100644
--- a/pkgs/development/libraries/rocfft/default.nix
+++ b/pkgs/development/libraries/rocfft/default.nix
@@ -5,6 +5,7 @@
 , runCommand
 , cmake
 , rocm-cmake
+, rocrand
 , hip
 , openmp
 , sqlite
@@ -49,6 +50,7 @@ let
     ] ++ lib.optionals buildTests [
       gtest
     ] ++ lib.optionals (buildTests || buildBenchmarks) [
+      rocrand
       boost
       fftw
       fftwFloat
