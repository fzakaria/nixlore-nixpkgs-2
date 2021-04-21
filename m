From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] sozu: 0.11.56 -> 0.12.0
Date: Wed, 21 Apr 2021 00:33:42 +0000
Message-ID: <120010.patch.eb67e1d3e2eb@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/eb67e1d3e2ebeb017bbbba2fa42a34e6ce36568a
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix   | 16 +++++++---------
 pkgs/top-level/all-packages.nix |  4 +++-
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 07f85c889c21..2522487bd6b7 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -1,26 +1,24 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, darwin }:
+{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "0.11.56";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    sha256 = "sha256-/XyBzhZCsX9sGk+iTFlDnblWfDCZdI4b9yfo4Z+Wp1U=";
+    sha256 = "sha256-oZ078U+Ly5CKk+XjjJ9TDAiYN+2CHng2kWgRThNo2XE=";
   };
 
   cargoSha256 = "sha256-xnps3/i6BpzdwUAQmb8aoOPc39L2P52y/ZDAeLoEIU8=";
 
-  buildInputs =
-    lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
 
   meta = with lib; {
-    description =
-      "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
+    description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
     homepage = "https://www.sozu.io";
-    license = licenses.agpl3;
-    maintainers = with maintainers; [ Br1ght0ne ];
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ Br1ght0ne netcrns ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5c2551fae4..a765e07dffe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8652,7 +8652,9 @@ in
 
   soundkonverter = libsForQt5.soundkonverter;
 
-  sozu = callPackage ../servers/sozu { };
+  sozu = callPackage ../servers/sozu {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   sparsehash = callPackage ../development/libraries/sparsehash { };
 
