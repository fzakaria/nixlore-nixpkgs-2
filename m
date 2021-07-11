From: "gfrascadorio" <gfrascadorio@sharklasers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lbzip2: latest gnulib requires autoconf 2.64
Date: Sun, 11 Jul 2021 02:02:05 +0000
Message-ID: <129904.patch.8f68b7c15d17@nixpkgs.nixlore.dev>
In-Reply-To: <129904@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904/commits/8f68b7c15d17682e950e507906d776c3a82086e2
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/lbzip2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/compression/lbzip2/default.nix b/pkgs/tools/compression/lbzip2/default.nix
index 4072dd43aef1..ad36ebb81de6 100644
--- a/pkgs/tools/compression/lbzip2/default.nix
+++ b/pkgs/tools/compression/lbzip2/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake ];
 
   preConfigure = ''
+    substituteInPlace configure.ac --replace 'AC_PREREQ([2.63])' 'AC_PREREQ(2.64)'
     ./build-aux/autogen.sh
   '';
 
