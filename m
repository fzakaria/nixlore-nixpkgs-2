From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbackup: Fix build error
Date: Thu, 12 May 2022 09:23:45 +0000
Message-ID: <172677.patch.07aba57bca44@nixpkgs.nixlore.dev>
In-Reply-To: <172677@nixpkgs.nixlore.dev>
References: <172677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172677/commits/07aba57bca44794f59ec60757c1d74793c6281c6
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug report: https://github.com/zbackup/zbackup/issues/160
---
 pkgs/tools/backup/zbackup/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/backup/zbackup/default.nix b/pkgs/tools/backup/zbackup/default.nix
index ee5cc6fd89e9..9b618ccec505 100644
--- a/pkgs/tools/backup/zbackup/default.nix
+++ b/pkgs/tools/backup/zbackup/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     ./protobuf-api-change.patch
   ];
 
+  # zbackup uses dynamic exception specifications which are not
+  # allowed in C++17
+  NIX_CFLAGS_COMPILE = [ "--std=c++14" ];
+
   buildInputs = [ zlib openssl protobuf lzo libunwind ];
   nativeBuildInputs = [ cmake protobufc ];
 
