From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] i810switch: deprecate phases
Date: Mon, 02 Aug 2021 18:59:05 +0000
Message-ID: <132443.patch.127ee35a5739@nixpkgs.nixlore.dev>
In-Reply-To: <132443@nixpkgs.nixlore.dev>
References: <132443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132443/commits/127ee35a573997a852358eaa7e4c7202ce70493a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/i810switch/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/i810switch/default.nix b/pkgs/os-specific/linux/i810switch/default.nix
index ffca983a35e0..993a19caadf1 100644
--- a/pkgs/os-specific/linux/i810switch/default.nix
+++ b/pkgs/os-specific/linux/i810switch/default.nix
@@ -3,8 +3,6 @@
 stdenv.mkDerivation {
   name = "i810switch-0.6.5";
 
-  phases = "unpackPhase installPhase";
-
   installPhase = "
     sed -i -e 's+/usr++' Makefile
     sed -i -e 's+^\\(.*putenv(\"PATH=\\).*$+\\1${pciutils}/sbin\");+' i810switch.c
