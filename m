From: "Thomas Sean Dominic Kelly" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow overriding firefox addon src
Date: Tue, 17 Aug 2021 11:16:25 +0000
Message-ID: <134427.patch.9c80547cbe0c@nixpkgs.nixlore.dev>
In-Reply-To: <134427@nixpkgs.nixlore.dev>
References: <134427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134427/commits/9c80547cbe0cb307edbab5fdf8e29bec6da9ffa5
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index 127f32dd61b6..0ddc82e2d546 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -2,19 +2,22 @@
 
 {
   name
-, url
+, url ? null
 , md5 ? ""
 , sha1 ? ""
 , sha256 ? ""
 , sha512 ? ""
 , fixedExtid ? null
 , hash ? ""
+, src ? ""
 }:
 
-stdenv.mkDerivation rec {
-
-  inherit name;
+let
   extid = if fixedExtid == null then "nixos@${name}" else fixedExtid;
+in
+stdenv.mkDerivation {
+  inherit name extid;
+
   passthru = {
     inherit extid;
   };
@@ -33,9 +36,11 @@ stdenv.mkDerivation rec {
     zip -r -q -FS "$out/$UUID.xpi" *
     rm -r "$out/$UUID"
   '';
-  src = fetchurl {
+
+  src = if url == null then src else fetchurl {
     url = url;
     inherit md5 sha1 sha256 sha512 hash;
   };
+
   nativeBuildInputs = [ coreutils unzip zip jq  ];
 }
