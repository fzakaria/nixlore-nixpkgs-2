From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: fix impure /bin/sh call in subprocess
Date: Wed, 12 Aug 2020 07:47:17 +0000
Message-ID: <95242.patch.b825ce835c9b@nixpkgs.nixlore.dev>
In-Reply-To: <95242@nixpkgs.nixlore.dev>
References: <95242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95242/commits/b825ce835c9ba2560f7dfc0d907b09c543976da7
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index d26d060da72a..b06ea4dda485 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -151,6 +151,8 @@ in with passthru; stdenv.mkDerivation {
   ];
 
   postPatch = ''
+    substituteInPlace Lib/subprocess.py \
+      --replace "'/bin/sh'" "'${bash}/bin/sh'"
   '' + optionalString (x11Support && (tix != null)) ''
     substituteInPlace "Lib/tkinter/tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
   '';
