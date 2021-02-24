From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.psutil: disable impure cpu_freq test
Date: Wed, 24 Feb 2021 15:34:46 +0000
Message-ID: <114249.patch.4f702f7e3063@nixpkgs.nixlore.dev>
In-Reply-To: <114249@nixpkgs.nixlore.dev>
References: <114249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114249/commits/4f702f7e3063c655eb3daff7aeef6d10b09fae74
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tries to reach into /sys/devices/system/cpu, which may fail on
non-NixOS.
---
 pkgs/development/python-modules/psutil/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 0871ca6a2087..a53005c7426a 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
     "disk_io_counters"
     "sensors_battery"
     "cpu_times"
+    "cpu_freq"
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ darwin.IOKit ];
