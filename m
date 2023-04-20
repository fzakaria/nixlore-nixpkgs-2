From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flock: 0.2.3 -> 0.4.0
Date: Thu, 20 Apr 2023 08:35:55 +0000
Message-ID: <227221.patch.383cdf727905@nixpkgs.nixlore.dev>
In-Reply-To: <227221@nixpkgs.nixlore.dev>
References: <227221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227221/commits/383cdf72790526d5f9aed9bcc4a297f35171398f
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/discoteq/flock/compare/v0.2.3...v0.4.0
---
 pkgs/development/tools/flock/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/flock/default.nix b/pkgs/development/tools/flock/default.nix
index a6ba410ec710..71ba58eedf9a 100644
--- a/pkgs/development/tools/flock/default.nix
+++ b/pkgs/development/tools/flock/default.nix
@@ -1,19 +1,27 @@
-{ stdenv, lib, fetchFromGitHub, autoreconfHook, ronn }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, autoreconfHook, ronn }:
 
 stdenv.mkDerivation rec {
   pname = "flock";
-  version = "0.2.3";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "discoteq";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1vdq22zhdfi7wwndsd6s7fwmz02fsn0x04d7asq4hslk7bjxjjzn";
+    sha256 = "sha256-cCpckORtogs6Nt7c5q2+z0acXAnALdLV6uzxa5ng3s4=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ronn ];
 
+  patches = [
+    (fetchpatch {
+      name = "fix-format-specifier.patch";
+      url = "https://github.com/discoteq/flock/commit/408bad42eb8d76cdd0c504c2f97f21c0b424c3b1.patch";
+      sha256 = "sha256-YuFKXWTBu9A2kBNqkg1Oek6vDbVo/y8dB1k9Fuh3QmA";
+    })
+  ];
+
   meta = with lib; {
     description = "Cross-platform version of flock(1)";
     maintainers = [ maintainers.matthewbauer ];
