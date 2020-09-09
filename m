From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilog: unstable-2019-08-01 -> unstable-2020-08-24
Date: Wed, 09 Sep 2020 16:53:23 +0000
Message-ID: <97567.patch.ea1009728ae8@nixpkgs.nixlore.dev>
In-Reply-To: <97567@nixpkgs.nixlore.dev>
References: <97567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97567/commits/ea1009728ae828691019c8502ac119a5f6a439e6
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build would previously fail due to a change in bison's behavior (see
https://github.com/steveicarus/iverilog/commit/5b699c1be73e789831db01e779a41478c0c62309
for more information). Updating to a more recent version fixes this
issue.

(cherry picked from commit 339f6248f6408d9c303c998ccc1f40e99e247cf4)
---
 pkgs/applications/science/electronics/verilog/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
index fa1efe299829..082d44ddc6e0 100644
--- a/pkgs/applications/science/electronics/verilog/default.nix
+++ b/pkgs/applications/science/electronics/verilog/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "iverilog";
-  version = "unstable-2019-08-01";
+  version = "unstable-2020-08-24";
 
   src = fetchFromGitHub {
-    owner  = "steveicarus";
+    owner = "steveicarus";
     repo = pname;
-    rev    = "c383d2048c0bd15f5db083f14736400546fb6215";
-    sha256 = "1zs0gyhws0qa315magz3w5m45v97knczdgbf2zn4d7bdb7cv417c";
+    rev = "d8556e4c86e1465b68bdc8d5ba2056ba95a42dfd";
+    sha256 = "sha256-sT9j/0Q2FD5MOGpH/quMGvAuM7t7QavRHKD9lX7Elfs=";
   };
 
   enableParallelBuilding = true;
