From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/98] spirv-tools: 1.3.243.0 -> 2023.2, remove spirv-headers version check
Date: Tue, 02 May 2023 08:12:13 +0000
Message-ID: <229429.patch.2c8f7f3911ed@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429/commits/2c8f7f3911ed36fa565b343ab54ade8a2a23825d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream versioning isn't consistent in the first place.
---
 pkgs/development/tools/spirv-tools/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
index 5ffda91a460e..c9061da1c180 100644
--- a/pkgs/development/tools/spirv-tools/default.nix
+++ b/pkgs/development/tools/spirv-tools/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "1.3.243.0";
+  version = "2023.2";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "sdk-${version}";
+    rev = "v${version}";
     hash = "sha256-l44Ru0WjROQEDNU/2YQJGti1uDZP9osRdfsXus5EGX0=";
   };
 
@@ -41,6 +41,5 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = [ maintainers.ralith ];
-    broken = (version != spirv-headers.version);
   };
 }
