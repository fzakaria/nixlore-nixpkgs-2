From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spidev: set platforms to linux only
Date: Fri, 07 May 2021 19:35:45 +0000
Message-ID: <122091.patch.74fecec74d1b@nixpkgs.nixlore.dev>
In-Reply-To: <122091@nixpkgs.nixlore.dev>
References: <122091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122091/commits/74fecec74d1b62bffbe5cb9acbb90d26052dbb9c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module interfaces with the linux kernel and its sysfs, so it is
unsupported on anything but Linux.
---
 pkgs/development/python-modules/spidev/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/spidev/default.nix b/pkgs/development/python-modules/spidev/default.nix
index 0d0fd582363e..90ca839bc1e0 100644
--- a/pkgs/development/python-modules/spidev/default.nix
+++ b/pkgs/development/python-modules/spidev/default.nix
@@ -19,6 +19,7 @@ buildPythonPackage rec {
     description = "Python bindings for Linux SPI access through spidev";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
+    platforms = platforms.linux;
   };
 
 }
