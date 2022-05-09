From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] palemoon: Use gcc10Stdenv
Date: Mon, 09 May 2022 21:48:21 +0000
Message-ID: <172253.patch.b660fd8977a5@nixpkgs.nixlore.dev>
In-Reply-To: <172253@nixpkgs.nixlore.dev>
References: <172253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172253/commits/b660fd8977a554f66fbeeab3e09c557aacb8f964
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c906177bb2e..12b3af4608c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28749,7 +28749,9 @@ with pkgs;
 
   osmscout-server = libsForQt5.callPackage ../applications/misc/osmscout-server { };
 
-  palemoon = callPackage ../applications/networking/browsers/palemoon { };
+  palemoon = callPackage ../applications/networking/browsers/palemoon {
+    stdenv = gcc10Stdenv;
+  };
 
   pamix = callPackage ../applications/audio/pamix { };
 
