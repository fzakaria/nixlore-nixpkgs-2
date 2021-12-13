From: "cherryblossom000" <31467609+cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris2: use `DYLD_LIBRARY_PATH` instead of `LD_LIBRARY_PATH` on macOS
Date: Mon, 13 Dec 2021 11:06:43 +0000
Message-ID: <150521.patch.cc9186270ae6@nixpkgs.nixlore.dev>
In-Reply-To: <150521@nixpkgs.nixlore.dev>
References: <150521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150521/commits/cc9186270ae658fb96359114860e5a972804548c
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS uses `DYLD_LIBRARY_PATH` instead of `LD_LIBRARY_PATH`.
---
 pkgs/development/compilers/idris2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index a8ac6431a4d3..ee4d59b68781 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
       --suffix IDRIS2_LIBS ':' "$out/${name}/lib" \
       --suffix IDRIS2_DATA ':' "$out/${name}/support" \
       --suffix IDRIS2_PATH ':' "${additionalIdris2Paths}" \
-      --suffix LD_LIBRARY_PATH ':' "$out/${name}/lib"
+      --suffix ${if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"} ':' "$out/${name}/lib"
   '';
 
   meta = {
