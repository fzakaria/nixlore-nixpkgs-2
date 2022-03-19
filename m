From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/graphics/sane/backends/brscan5/default.nix
Date: Sat, 19 Mar 2022 22:28:51 +0000
Message-ID: <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
In-Reply-To: <164903@nixpkgs.nixlore.dev>
References: <164903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164903/commits/981cabb1a0208bd5271ae1246f8a91d82b9404c1
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/sane/backends/brscan5/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
index 7df52b08e357..9f76a0dd0b7d 100644
--- a/pkgs/applications/graphics/sane/backends/brscan5/default.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
@@ -43,9 +43,9 @@ stdenv.mkDerivation rec {
       ${myPatchElf "opt/brother/scanner/brscan5/brscan_cnetconfig"}
       ${myPatchElf "opt/brother/scanner/brscan5/brscan_gnetconfig"}
 
-      for a in opt/brother/scanner/brscan5/*.so.* opt/brother/scanner/brscan5/brscan_[cg]netconfig; do
-        if ! test -L $a; then
-          patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $a
+      for file in opt/brother/scanner/brscan5/*.so.* opt/brother/scanner/brscan5/brscan_[cg]netconfig; do
+        if ! test -L $file; then
+          patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $file
         fi
       done
 
