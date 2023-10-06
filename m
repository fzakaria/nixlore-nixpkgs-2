From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] persistent-cache-cpp: Propagate leveldb
Date: Fri, 06 Oct 2023 14:59:32 +0000
Message-ID: <259393.patch.3ddfc8671c4a@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393/commits/3ddfc8671c4a16ec095eb4fa7017631b30afc747
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpersistent-cache-cpp is a static library that still needs to be linked with leveldb.
Propagating this dependency is easier than trying & failing to link.
---
 pkgs/by-name/pe/persistent-cache-cpp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
index 176ee80d6892..168f9656bdcb 100644
--- a/pkgs/by-name/pe/persistent-cache-cpp/package.nix
+++ b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
@@ -69,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     lomiri.cmake-extras
+  ];
+
+  propagatedBuildInputs = [
     leveldb
   ];
 
