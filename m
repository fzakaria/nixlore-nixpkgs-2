From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzlib: add shared objects to build
Date: Sat, 27 Aug 2022 00:28:41 +0000
Message-ID: <188446.patch.932827dd0579@nixpkgs.nixlore.dev>
In-Reply-To: <188446@nixpkgs.nixlore.dev>
References: <188446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188446/commits/932827dd057936950787eea1a8d2effc80ddeb72
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lzlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/lzlib/default.nix b/pkgs/development/libraries/lzlib/default.nix
index d0064947c929..7ddf4fa5f178 100644
--- a/pkgs/development/libraries/lzlib/default.nix
+++ b/pkgs/development/libraries/lzlib/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
   makeFlags = [ "CC:=$(CC)" ];
   doCheck = true;
 
+  configureFlags = [ "--enable-shared" ];
+
   meta = with lib; {
     homepage = "https://www.nongnu.org/lzip/${pname}.html";
     description =
