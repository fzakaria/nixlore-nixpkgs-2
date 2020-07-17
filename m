From: "Joe Doyle" <joethedoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] securefs 0.8.3 -> 0.11.0
Date: Fri, 17 Jul 2020 01:21:33 +0000
Message-ID: <93319.patch.37eb4ac806f5@nixpkgs.nixlore.dev>
In-Reply-To: <93319@nixpkgs.nixlore.dev>
References: <93319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93319/commits/37eb4ac806f5620fd1742fe792948f9a104410c4
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/securefs/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/securefs/default.nix b/pkgs/tools/filesystems/securefs/default.nix
index c5a5af212d90..ab24bd5e31be 100644
--- a/pkgs/tools/filesystems/securefs/default.nix
+++ b/pkgs/tools/filesystems/securefs/default.nix
@@ -1,19 +1,20 @@
 { stdenv, fetchFromGitHub
 , cmake
-, fuse }:
+, fuse, utf8proc }:
 
 stdenv.mkDerivation rec {
   pname = "securefs";
-  version = "0.8.3";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
-    sha256 = "0nf0bd163gz844mikqab2mh7xjlj31ixa6hi85qxdifyjpfjv7y4";
+    sha256 = "06iidgkpzr935qjib7m6pcpbq07a1fi8f4navl3wfxypzisgvmwn";
     rev = version;
     repo = "securefs";
     owner = "netheril96";
+    fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ utf8proc cmake ];
   buildInputs = [ fuse ];
 
   enableParallelBuilding = true;
