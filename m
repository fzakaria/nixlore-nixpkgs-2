From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop: 3.0.0 -> 3.0.1
Date: Thu, 03 Sep 2020 17:00:36 +0000
Message-ID: <97032.patch.d1ffe81e1360@nixpkgs.nixlore.dev>
In-Reply-To: <97032@nixpkgs.nixlore.dev>
References: <97032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97032/commits/d1ffe81e1360ad12693345a945f74ac266a3f28d
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 2d86894808c4..fe4622f3381e 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -1,28 +1,18 @@
 { lib, fetchFromGitHub, stdenv, autoreconfHook
 , ncurses, IOKit, python3
-, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
   pname = "htop";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "htop-dev";
     repo = pname;
     rev = version;
-    sha256 = "096gdnpaszs5rfp7qj8npi2jkvdqpp8mznn89f97ykrg6pgagwq4";
+    sha256 = "0kjlphdvwwbj91kk91s4ksc954d3c2bznddzx2223jmb1bn9rcsa";
   };
 
-  patches = [
-    # Never use glyphs for checkmarks. Issue - https://github.com/htop-dev/htop/issues/29
-    # Remove with the next release.
-    (fetchpatch {
-      url = "https://github.com/htop-dev/htop/commit/96074058278829facb86f6f4de099d56a00a0c0e.patch";
-      sha256 = "1rnfvjfsvfgr1s7kzr1hk6nwik6shcq4mg6dlbgdq0f2fz0cnazk";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook python3 ];
 
   buildInputs = [ ncurses
