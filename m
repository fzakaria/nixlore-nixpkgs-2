From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hop: fix build
Date: Sun, 13 Sep 2020 06:20:46 +0000
Message-ID: <97887.patch.d53864588fcd@nixpkgs.nixlore.dev>
In-Reply-To: <97887@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887/commits/d53864588fcdfb29ea15cb258be55aeeb024f2da
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure process tries to escape the sandbox by writing into /tmp
---
 pkgs/development/compilers/hop/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/hop/default.nix b/pkgs/development/compilers/hop/default.nix
index f63f4169bc36..49687cfb2d81 100644
--- a/pkgs/development/compilers/hop/default.nix
+++ b/pkgs/development/compilers/hop/default.nix
@@ -7,6 +7,10 @@ stdenv.mkDerivation rec {
     sha256 = "1bvp7pc71bln5yvfj87s8750c6l53wjl6f8m12v62q9926adhwys";
   };
 
+  postPatch = ''
+    substituteInPlace configure --replace "(os-tmp)" '(getenv "TMPDIR")'
+  '';
+
   buildInputs = [ bigloo ];
 
   preConfigure = ''
