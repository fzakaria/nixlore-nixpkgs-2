From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Added missing sha1 and sha512 flags
Date: Sun, 28 Jun 2020 14:18:16 +0000
Message-ID: <91724.patch.5f8eca546129@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724/commits/5f8eca5461297a11b4ef42d5f93f47974a300117
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index b199a46e7934..c232e4cdacee 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -2,15 +2,19 @@
 let
 
 in
-  { name,
-  url,
-  sha256,
+  {
+  name
+, url
+, md5 ? ""
+, sha1 ? ""
+, sha256 ? ""
+, sha512 ? ""
 }:
 
 stdenv.mkDerivation rec {
 
   inherit name;
-  extid = "${sha256}@${name}";
+  extid = "${src.outputHash}@${name}";
   passthru = {
     exitd=extid;
   };
@@ -31,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
   src = fetchurl {
     url = url;
-    sha256 = sha256;
+    inherit md5 sha1 sha256 sha512;
   };
   nativeBuildInputs = [ coreutils unzip zip jq  ];
 }
