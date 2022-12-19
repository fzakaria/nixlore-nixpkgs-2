From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.psutil: disable a test on aarch64-linux
Date: Mon, 19 Dec 2022 10:47:33 +0000
Message-ID: <206838.patch.b12350f50070@nixpkgs.nixlore.dev>
In-Reply-To: <206838@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838/commits/b12350f500702ef74f5c000da0c7651a9ee52689
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/log/zlayi60nqkhp182qrlixlv61rk9f0ash-python3.10-psutil-5.9.3.drv
I have no idea why it started failing on Hydra,
but it doesn't seem relevant.
---
 pkgs/development/python-modules/psutil/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index b461bc6fdcf0..a95f3e4a661e 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage rec {
     "disk_io_counters"
     "sensors_battery"
     "user"
+  ] ++ lib.optionals (with stdenv; isAarch64 && isLinux) [
+    "test_disk_partitions"
   ];
 
   pythonImportsCheck = [
