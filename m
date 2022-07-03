From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] codec2: fix build
Date: Sun, 03 Jul 2022 19:12:45 +0000
Message-ID: <180039.patch.9d51787b536d@nixpkgs.nixlore.dev>
In-Reply-To: <180039@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039/commits/9d51787b536d843926dfd232f806ca0f5b5f5546
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/codec2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/codec2/default.nix b/pkgs/development/libraries/codec2/default.nix
index b921cb2bbba8..e360279c6a44 100644
--- a/pkgs/development/libraries/codec2/default.nix
+++ b/pkgs/development/libraries/codec2/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   # Install a binary that is used by openwebrx
   postInstall = ''
-    install -Dm0755 src/freedv_rx $out/bin/
+    install -Dm0755 src/freedv_rx -t $out/bin/
   '';
 
   # Swap keyword order to satisfy SWIG parser
