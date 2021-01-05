From: "Daniel Edgecumbe" <git@esotericnonsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: fix compilation errors by upgrading to latest master
Date: Tue, 05 Jan 2021 19:24:16 +0000
Message-ID: <108502.patch.36db5647aa50@nixpkgs.nixlore.dev>
In-Reply-To: <108502@nixpkgs.nixlore.dev>
References: <108502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108502/commits/36db5647aa50937d5f05a9a06f9b786ca231059d
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flatbuffers/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
index 424aeb8637d4..4bd4b4ec2680 100644
--- a/pkgs/development/libraries/flatbuffers/default.nix
+++ b/pkgs/development/libraries/flatbuffers/default.nix
@@ -2,13 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "flatbuffers";
-  version = "1.12.0";
+  # Fixes https://github.com/google/flatbuffers/issues/5950
+  # Compilation errors [gcc 10.1, Linux 5.6]
+  version = "795408115ac4a54b6cde291f4703473d5ff0bf8a"; # post 1.12.0
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
-    rev = "v${version}";
-    sha256 = "0f7xd66vc1lzjbn7jzd5kyqrgxpsfxi4zc7iymhb5xrwyxipjl1g";
+    rev = version;
+    sha256 = "1zaqqcjpmh8vp1bm4vms6csl1jazyflvsrn9wrmw04kayb707ily";
   };
 
   preConfigure = stdenv.lib.optional stdenv.buildPlatform.isDarwin ''
