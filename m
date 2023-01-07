From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uasm: 2.55 -> 2.56.2
Date: Sat, 07 Jan 2023 13:38:00 +0000
Message-ID: <209479.patch.09edc1bf5b6a@nixpkgs.nixlore.dev>
In-Reply-To: <209479@nixpkgs.nixlore.dev>
References: <209479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209479/commits/09edc1bf5b6a6f791e0c126400a17b300fe907c2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/uasm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
index 2c8d6eb21aeb..cae9a17ccca4 100644
--- a/pkgs/development/compilers/uasm/default.nix
+++ b/pkgs/development/compilers/uasm/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "uasm";
-  version = "2.55";
+  version = "2.56.2";
 
   src = fetchFromGitHub {
     owner = "Terraspace";
@@ -17,10 +17,10 @@ stdenv.mkDerivation rec {
     # the given path has multiple possibilities: #<Git::Ref:0x00007f618689c378>, #<Git::Ref:0x00007f618689c1e8>
     # Probably because upstream has both a tag and a branch with the same name
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
+    hash = "sha256-QiRBscY6zefeLDDVhS/+j9yIJ+5QhgkDQh1CLl/CslM=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
+  patches = [
     (fetchpatch {
       name = "fix-v2_55-compilation-on-macos.patch";
       url = "https://github.com/Terraspace/UASM/commit/b50c430cc3083c7f32e288a9f64fe1cafb03091d.patch";
