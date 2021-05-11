From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squashfs-tools-ng: enableParallelBuilding
Date: Tue, 11 May 2021 22:00:26 +0000
Message-ID: <122649.patch.93be5378ca7c@nixpkgs.nixlore.dev>
In-Reply-To: <122649@nixpkgs.nixlore.dev>
References: <122649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122649/commits/93be5378ca7c1b1de0cdcbce50c89396fd44f2bc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j48.
---
 pkgs/tools/filesystems/squashfs-tools-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/squashfs-tools-ng/default.nix b/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
index 6a56d915c4a4..d0ad7803c791 100644
--- a/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
+++ b/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ doxygen graphviz pkg-config perl ];
   buildInputs = [ bzip2 zlib xz lz4 lzo zstd ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "https://github.com/AgentD/squashfs-tools-ng";
     license = licenses.gpl3Plus;
