From: "Joe DeVivo" <joe.devivo@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains.rust-rover: fix darwin install
Date: Tue, 03 Oct 2023 15:07:00 +0000
Message-ID: <258814.patch.c762e7ac6f51@nixpkgs.nixlore.dev>
In-Reply-To: <258814@nixpkgs.nixlore.dev>
References: <258814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258814/commits/c762e7ac6f51b26653606d6b3045f20b4ba4ad1d
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JetBrains doesn't guarantee that the macOS app will be called
`${product}.app` so I modified the installPhase to copy *.app instead
of ${product}.app, which fails on file does not exist for Rust Rover,
which is `RustRover 2023.2 EAP.app`

I've tested with some other JetBrains apps on darwin aarch64 and they
continue to build as expected.
---
 pkgs/applications/editors/jetbrains/darwin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
index bd14cf2ffdad..8f743735be8c 100644
--- a/pkgs/applications/editors/jetbrains/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/darwin.nix
@@ -25,9 +25,9 @@ stdenvNoCC.mkDerivation {
   dontFixup = true;
   installPhase = ''
     runHook preInstall
-    APP_DIR="$out/Applications/${product}.app"
+    APP_DIR="$out/Applications/"
     mkdir -p "$APP_DIR"
-    cp -Tr "${product}.app" "$APP_DIR"
+    cp -r *.app "$APP_DIR"
     mkdir -p "$out/bin"
     cat << EOF > "$out/bin/${loname}"
     open -na '$APP_DIR' --args "\$@"
