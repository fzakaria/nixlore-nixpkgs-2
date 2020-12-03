From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/graalvm/community-edition.nix
Date: Thu, 03 Dec 2020 18:47:33 +0000
Message-ID: <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815/commits/bacce7e6c36eb81155492e65f57b02b5f52ed702
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
index c3d59a7406e4..f3a03b364743 100644
--- a/pkgs/development/compilers/graalvm/community-edition.nix
+++ b/pkgs/development/compilers/graalvm/community-edition.nix
@@ -166,12 +166,11 @@ let
 
         # $out/bin/native-image needs zlib to build native executables.
         propagatedBuildInputs = [ setJavaClassPath zlib ] ++
-                                # On Darwin native-image calls clang and it
-                                # tries to include <Foundation/Foundation.h>,
-                                # and Interactive Ruby (irb) requires OpenSSL
-                                # headers.
-                                lib.optionals stdenv.hostPlatform.isDarwin
-                                  [ Foundation openssl ];
+          # On Darwin native-image calls clang and it
+          # tries to include <Foundation/Foundation.h>,
+          # and Interactive Ruby (irb) requires OpenSSL
+          # headers.
+          lib.optionals stdenv.hostPlatform.isDarwin [ Foundation openssl ];
 
         doInstallCheck = true;
         installCheckPhase = ''
