From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graalvm8-ce, graalvm11-ce: link jni_md.h to include folder
Date: Sat, 23 Jan 2021 06:41:45 +0000
Message-ID: <110567.patch.ff3e401d1228@nixpkgs.nixlore.dev>
In-Reply-To: <110567@nixpkgs.nixlore.dev>
References: <110567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110567/commits/ff3e401d1228ef096209af2d4fb42da0113c2d63
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/nix-shell-environment-to-debug-a-build-of-an-r-package/11010/4
---
 pkgs/development/compilers/graalvm/community-edition.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
index 3a8fca2c1a05..0cecfe5889eb 100644
--- a/pkgs/development/compilers/graalvm/community-edition.nix
+++ b/pkgs/development/compilers/graalvm/community-edition.nix
@@ -182,7 +182,10 @@ let
           "11-darwin-amd64" = ''
             echo ""
           '';
-        }.${javaVersionPlatform};
+        }.${javaVersionPlatform} + ''
+          # jni.h expects jni_md.h to be in the header search path.
+          ln -s $out/include/linux/*_md.h $out/include/
+        '';
 
         dontStrip = true;
 
