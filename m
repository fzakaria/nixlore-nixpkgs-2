From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig_210: mark as insecure
Date: Sat, 11 Jul 2020 11:23:13 +0000
Message-ID: <92921.patch.8dbaa0ee3d2f@nixpkgs.nixlore.dev>
In-Reply-To: <92921@nixpkgs.nixlore.dev>
References: <92921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92921/commits/8dbaa0ee3d2f6a328307122c10df68bf7525807b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/2.10.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/2.10.nix b/pkgs/development/libraries/fontconfig/2.10.nix
index 635baff796b7..3131da1b6ea2 100644
--- a/pkgs/development/libraries/fontconfig/2.10.nix
+++ b/pkgs/development/libraries/fontconfig/2.10.nix
@@ -43,5 +43,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd2; # custom but very bsd-like
     platforms = platforms.all;
     maintainers = [ maintainers.vcunat ];
+    # this package is unused in nixpkgs, removed in 20.09
+    knownVulnerabilities = [ "CVE-2016-5384" ];
   };
 }
