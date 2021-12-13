From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelfUnstable: 2021-11-16 -> unstable-2021-12-07
Date: Mon, 13 Dec 2021 18:54:56 +0000
Message-ID: <150588.patch.ca4eb68979b7@nixpkgs.nixlore.dev>
In-Reply-To: <150588@nixpkgs.nixlore.dev>
References: <150588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150588/commits/ca4eb68979b79a1d13de44d461f2f0f16edf5513
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest git to gix build on `gcc-12` due to
missing headers:

    patchelf.cc:167:10: error: 'optional' in namespace 'std'
        does not name a template type
      167 |     std::optional<std::reference_wrapper<Elf_Shdr>> findSection2(const SectionName & sectionName);
          |          ^~~~~~~~
    patchelf.cc:42:1: note: 'std::optional' is defined
      in header '<optional>'; did you forget to '#include <optional>'?
       41 | #include "elf.h"
      +++ |+#include <optional>
       42 |

While at it switched to more common "unstable-YYYYMMDD" convention.
---
 pkgs/development/tools/misc/patchelf/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 740015dbe984..2dadf1cdc5cc 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "patchelf-${version}";
-  version = "2021-11-16";
+  version = "unstable-2021-12-07";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "patchelf";
-    rev = "a174cf3006baf31e0e9eaa62bc9adead93af63f7";
-    sha256 = "sha256-cKZ4DE70R5XiIqfnIVAl2s7a1bJxaaPpuCmxs3pxFRU=";
+    rev = "fbf108f581cb723eff58c1d82aae6bae10820f80";
+    sha256 = "sha256-wRj/dx27nEau5/8g1n+S5ppqq7+kDmBqdGw97WP2Vo8=";
   };
 
   # Drop test that fails on musl (?)
