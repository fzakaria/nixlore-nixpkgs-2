From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/80] python3Packages.psutil: disable a test more often
Date: Tue, 10 Jan 2023 16:46:50 +0000
Message-ID: <210066.patch.9ac367a28d5e@nixpkgs.nixlore.dev>
In-Reply-To: <210066@nixpkgs.nixlore.dev>
References: <210066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210066/commits/9ac367a28d5eb92189667d46c2ac9982d23ff1bb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings the expression closer to nixpkgs master.
The test just fails on almost all Hydra builders and is annoying:
https://hydra.nixos.org/build/205213788#tabs-buildsteps
---
 pkgs/development/python-modules/psutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index a95f3e4a661e..795f56b05755 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -52,8 +52,8 @@ buildPythonPackage rec {
     "disk_io_counters"
     "sensors_battery"
     "user"
-  ] ++ lib.optionals (with stdenv; isAarch64 && isLinux) [
-    "test_disk_partitions"
+  ] ++ lib.optionals stdenv.isLinux [
+    "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
   ];
 
   pythonImportsCheck = [
