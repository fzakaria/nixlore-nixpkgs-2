From: "Yan" <yanabuarab@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mongoc: add patch documentation
Date: Mon, 13 Feb 2023 21:34:37 +0000
Message-ID: <216226.patch.3dbc3b9c6502@nixpkgs.nixlore.dev>
In-Reply-To: <216226@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226/commits/3dbc3b9c6502c48c71c3e9598a7f47d4d7bdcd6e
X-GitHub-Login: tux1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mongoc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
index 97490748540e..905d8330fe4d 100644
--- a/pkgs/development/libraries/mongoc/default.nix
+++ b/pkgs/development/libraries/mongoc/default.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
 
   # https://github.com/NixOS/nixpkgs/issues/25585
   preFixup = ''rm -rf "$(pwd)" '';
+  # https://github.com/mongodb/mongo-c-driver/pull/1157
+  # related:
+  # https://github.com/NixOS/nixpkgs/issues/144170
+  # mongoc's cmake incorrectly injects a prefix to library paths, breaking Nix. This removes the prefix from paths.
   postPatch = ''
     substituteInPlace src/libmongoc/CMakeLists.txt \
       --replace "\\\''${prefix}/" ""
