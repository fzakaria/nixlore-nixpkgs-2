From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arduino-language-server: add changelog to meta
Date: Fri, 13 Jan 2023 20:28:28 +0000
Message-ID: <210574.patch.e38b57f07f2a@nixpkgs.nixlore.dev>
In-Reply-To: <210574@nixpkgs.nixlore.dev>
References: <210574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210574/commits/e38b57f07f2ab6b46a7992da741cd682ff6f1b51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arduino/arduino-language-server/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
index b1b4409ddc67..61be34abf94e 100644
--- a/pkgs/development/embedded/arduino/arduino-language-server/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub }:
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+}:
 
 buildGoModule rec {
   pname = "arduino-language-server";
@@ -7,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "arduino";
     repo = "arduino-language-server";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-A5JcHdcSrRC1BxoJsPtLKBq1fu58SvwHm9hbgu8Uy5k=";
   };
 
@@ -22,11 +26,14 @@ buildGoModule rec {
     "-w"
     "-X github.com/arduino/arduino-language-server/version.versionString=${version}"
     "-X github.com/arduino/arduino-language-server/version.commit=unknown"
-  ] ++ lib.optionals stdenv.isLinux [ "-extldflags '-static'" ];
+  ] ++ lib.optionals stdenv.isLinux [
+    "-extldflags '-static'"
+  ];
 
   meta = with lib; {
-    inherit (src.meta) homepage;
     description = "An Arduino Language Server based on Clangd to Arduino code autocompletion";
+    homepage = "https://github.com/arduino/arduino-language-server";
+    changelog = "https://github.com/arduino/arduino-language-server/releases/tag/${version}":
     license = licenses.asl20;
     maintainers = with maintainers; [ BattleCh1cken ];
   };
