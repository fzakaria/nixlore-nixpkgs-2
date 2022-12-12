From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Mon, 12 Dec 2022 17:51:03 +0000
Message-ID: <205811.patch.50b9e24d53fd@nixpkgs.nixlore.dev>
In-Reply-To: <205811@nixpkgs.nixlore.dev>
References: <205811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205811/commits/50b9e24d53fd2a1f9a493eb6955bb3658a061cb6
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsolv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libsolv/default.nix b/pkgs/development/libraries/libsolv/default.nix
index 1c6a6370eb54..6ae972b51d9f 100644
--- a/pkgs/development/libraries/libsolv/default.nix
+++ b/pkgs/development/libraries/libsolv/default.nix
@@ -23,16 +23,16 @@ stdenv.mkDerivation rec {
     "-DENABLE_ZSTD_COMPRESSION=true"
     "-DENABLE_ZCHUNK_COMPRESSION=true"
     "-DWITH_SYSTEM_ZCHUNK=true"
-  ] ++ lib.optionals ( withRpm ) [
+  ] ++ lib.optionals withRpm [
     "-DENABLE_PUBKEY=true"
     "-DENABLE_RPMDB=true"
     "-DENABLE_RPMDB_BYRPMHEADER=true"
     "-DENABLE_RPMMD=true"
-  ] ;
+  ];
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
   buildInputs = [ zlib xz bzip2 zchunk zstd expat db ]
-                ++ lib.optionals ( withRpm ) [ rpm ];
+    ++ lib.optional withRpm rpm;
 
   meta = with lib; {
     description = "A free package dependency solver";
