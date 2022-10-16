From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdrm: fix builds without valgrind
Date: Sun, 16 Oct 2022 07:23:29 +0000
Message-ID: <196243.patch.5fa524e1fa7b@nixpkgs.nixlore.dev>
In-Reply-To: <196243@nixpkgs.nixlore.dev>
References: <196243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196243/commits/5fa524e1fa7b1c7685b64b3063003ef4c906f590
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind support must be explicitly disabled
when it is omitted from the build inputs
---
 pkgs/development/libraries/libdrm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index 72ecdc51ab13..2f768c101686 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.hostPlatform.isAarch [
     "-Dtegra=enabled"
     "-Detnaviv=enabled"
+  ] ++ lib.optionals (!withValgrind) [
+    "-Dvalgrind=disabled"
   ];
 
   meta = with lib; {
