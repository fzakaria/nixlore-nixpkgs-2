From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/61] talon: patch required ssl version
Date: Mon, 30 Jan 2023 10:02:38 +0000
Message-ID: <213532.patch.607a8e1bbf33@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/607a8e1bbf330a9f6dc98621acbd17fb82ba4deb
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index 6bbf2ed1f7cf..bf9bbb47eb1a 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -201,6 +201,12 @@ stdenv.mkDerivation rec {
     ${if useBinarySkiaSharp then "cp lib/libSkiaSharp.so $out/lib" else ""}
     ${if useBinaryWav2letter then "cp lib/libw2l-o.so $out/lib" else ""}
 
+    # openssl.out provides: libcrypto.so  libcrypto.so.3  libssl.so  libssl.so.3
+    # but talon requires: libssl.so.1.1  libcrypto.so.1.1
+    patchelf $out/bin/talon \
+      --replace-needed libssl.so.1.1 libssl.so \
+      --replace-needed libcrypto.so.1.1 libcrypto.so
+
     # TODO copy some? dont copy all python
     rm -rf resources/python
     cp -r resources $out/opt/talon/resources
