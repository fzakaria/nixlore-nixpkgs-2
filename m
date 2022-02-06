From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8: partially fix Darwin build
Date: Sun, 06 Feb 2022 02:42:51 +0000
Message-ID: <158316.patch.1bf3f83e712a@nixpkgs.nixlore.dev>
In-Reply-To: <158316@nixpkgs.nixlore.dev>
References: <158316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158316/commits/1bf3f83e712a8ee5a8ff7fb78df8aee5f40ce941
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the system libraries on Darwin to fix the issue of missing `os/signpost.h`.
This fixes one of the issues present and doesn't allow a clean compilation
yet.
---
 pkgs/development/libraries/v8/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index 1d2911c1313f..3ca5d58cc75d 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -138,7 +138,9 @@ stdenv.mkDerivation rec {
     darwin.DarwinTools
     python3.pkgs.setuptools
   ];
-  buildInputs = [ glib icu ];
+  buildInputs = [ glib icu ] ++ lib.optionals stdenv.isDarwin [
+    darwin.Libsystem
+  ];
 
   ninjaFlags = [ ":d8" "v8_monolith" ];
 
