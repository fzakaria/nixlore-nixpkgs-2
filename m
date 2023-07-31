From: "justinlime" <justinlime1999@gmail.coim>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] farge: fix dependencies & font issue
Date: Mon, 31 Jul 2023 22:09:45 +0000
Message-ID: <246444.patch.d78c7243b329@nixpkgs.nixlore.dev>
In-Reply-To: <246444@nixpkgs.nixlore.dev>
References: <246444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246444/commits/d78c7243b329d9fb74d8687e4c23c1150a094fca
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/farge/default.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
index 6b4dcb64efcd..1abffc64e026 100644
--- a/pkgs/tools/misc/farge/default.nix
+++ b/pkgs/tools/misc/farge/default.nix
@@ -1,8 +1,9 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, bash
+, makeBinaryWrapper
 , bc
+, libnotify
 , feh
 , grim
 , imagemagick
@@ -24,14 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vCMuFMGcI4D4EzbSsXeNGKNS6nBFkfTcAmSzb9UMArc=";
   };
 
-  buildInputs = [ bash bc feh imagemagick ]
-    ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
-    ++ lib.optionals x11Support [ xcolor ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # Ensure the following programs are found within $PATH
+  wrapperPath = lib.makeBinPath ([
+    bc
+    feh
+    #Needed to fix convert: unable to read font `(null)' @ error/annotate.c/RenderFreetype issue
+    (imagemagick.override { ghostscriptSupport = true;})
+    libnotify #Needed for the notify-send function call from the script
+  ] ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
+    ++ lib.optionals x11Support [ xcolor ]);
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     install -m755 farge $out/bin
+    wrapProgram $out/bin/farge \
+        --prefix PATH : "${finalAttrs.wrapperPath}"
     runHook postInstall
   '';
 
@@ -40,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sdushantha/farge";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ jtbx ];
+    maintainers = with maintainers; [ jtbx justinlime ];
     mainProgram = "farge";
   };
 })
