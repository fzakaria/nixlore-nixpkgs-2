From: "Daniel Edgecumbe" <d@esotericnonsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmer: Add cargo hashes for Python 3.6/3.7/3.9 support
Date: Mon, 11 Jan 2021 18:34:40 +0000
Message-ID: <109039.patch.c2028d7070bc@nixpkgs.nixlore.dev>
In-Reply-To: <109039@nixpkgs.nixlore.dev>
References: <109039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109039/commits/c2028d7070bc4ca602e74f9293252009ea794aa7
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmer/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
index e8307365574c..b214b2b9ae01 100644
--- a/pkgs/development/python-modules/wasmer/default.nix
+++ b/pkgs/development/python-modules/wasmer/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , maturin
 , buildPythonPackage
-, isPy38
+, pythonOlder
 , python
 }:
 let
@@ -20,7 +20,12 @@ let
       sha256 = "0302lcfjlw7nz18nf86z6swhhpp1qnpwcsm2fj4avl22rsv0h78j";
     };
 
-    cargoSha256 = "0d83dniijjq8rc4fcwj6ja5x4hxh187afnqfd8c9fzb8nx909a0v";
+    cargoSha256 = {
+      "3.9" = "15f80m41hapcbms0ydgadj8ykk811sgbzxjqlvmh68rw6qz4pbng";
+      "3.8" = "0d83dniijjq8rc4fcwj6ja5x4hxh187afnqfd8c9fzb8nx909a0v";
+      "3.7" = "0f9s454spr5kj5lzhni0kv0lyq8facb3kdsa1qbrx7vmh2qyis80";
+      "3.6" = "0kvfz1pv5lfrkfy6zjs6zx7c79jczb8jnz2f8mb35vrj21y2lhg4";
+    }.${python.pythonVersion};
 
     nativeBuildInputs = [ maturin python ];
 
@@ -50,8 +55,7 @@ let
 in
 buildPythonPackage rec {
   inherit pname version;
-  # we can only support one python version because the cargo hash changes with the python version
-  disabled = !isPy38;
+  disabled = pythonOlder "3.6";
 
   format = "wheel";
   src = wheel;
