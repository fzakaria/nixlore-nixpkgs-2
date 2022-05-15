From: "nanashi0x74" <rian.lindenberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] flutter: use `dart pub` instead of deprecated pub command
Date: Sun, 15 May 2022 21:48:31 +0000
Message-ID: <173200.patch.2cdbc00b2c3c@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200/commits/2cdbc00b2c3c74d0ad1b78d7e809d6c94cddad82
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 43538ede339e..28a78c3e3060 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -61,7 +61,7 @@ let
                  # path is relative otherwise it's replaced by /build/flutter
 
       pushd "$FLUTTER_TOOLS_DIR"
-      ${dart}/bin/pub get --offline
+      ${dart}/bin/dart pub get --offline
       popd
 
       local revision="$(cd "$FLUTTER_ROOT"; git rev-parse HEAD)"
