From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] metamath: refer to tag rather than commit
Date: Mon, 28 Dec 2020 08:28:59 +0000
Message-ID: <107785.patch.a856e800f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <107785@nixpkgs.nixlore.dev>
References: <107785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107785/commits/a856e800f7a019c10598b11496cf21890f856fb6
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/metamath/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
index 8c916f1b1b33..526ed66a7f9d 100644
--- a/pkgs/development/interpreters/metamath/default.nix
+++ b/pkgs/development/interpreters/metamath/default.nix
@@ -1,15 +1,17 @@
 { stdenv, fetchFromGitHub, autoreconfHook }:
 
-stdenv.mkDerivation {
-  pname = "metamath";
+let
   version = "0.194";
+in stdenv.mkDerivation {
+  pname = "metamath";
+  inherit version;
 
   buildInputs = [ autoreconfHook ];
 
   src = fetchFromGitHub {
     owner = "metamath";
     repo = "metamath-exe";
-    rev = "01ff8f0d7a4b4e90c9885f9021fe8a944771cee6";
+    rev = "v${version}";
     sha256 = "1bc5h2jdqbgna8zbhqyphlqcldz4vddg72r2rnjjjzxnxb2skvj7";
   };
 
