From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glm: fix build on clang (no -fno-ipa-modref support)
Date: Fri, 01 Apr 2022 23:58:46 +0000
Message-ID: <166888.patch.4657580cab1c@nixpkgs.nixlore.dev>
In-Reply-To: <166888@nixpkgs.nixlore.dev>
References: <166888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166888/commits/4657580cab1c64ad1c460d586827ebfc4d55801f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change build on clang failed as:

    $ nix build --impure --expr 'with import ./. {}; glm.override { stdenv = clangStdenv; }' -L
    ...
    glm>     ".../clang++"
    glm>   is not able to compile a simple test program.

It happens due to `NIX_CFLAGS_COMPILE = "-fno-ipa-modref";`. Let's use more
portable `-fno-strict-aliasing` that works on more compilers.

It's also a more conservative fix.
---
 pkgs/development/libraries/glm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
index 9957df4cdd40..22465c15c73d 100644
--- a/pkgs/development/libraries/glm/default.nix
+++ b/pkgs/development/libraries/glm/default.nix
@@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=102823
-  NIX_CFLAGS_COMPILE = "-fno-ipa-modref";
+  # https://github.com/g-truc/glm/pull/1087
+  NIX_CFLAGS_COMPILE = "-fno-strict-aliasing";
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=OFF"
