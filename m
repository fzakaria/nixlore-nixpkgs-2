From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] dart: add some assertions
Date: Fri, 15 Jan 2021 20:47:47 +0000
Message-ID: <109477.patch.577645d09fe5@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477/commits/577645d09fe5bae5f3a5244ba12e3ec13b488a6e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/dart/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index cf92e723a612..5fb180201b96 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -9,6 +9,9 @@
     x86_64 = "x64";
     i686 = "ia32";
     aarch64 = "arm64";
+    # Make sure that if the user overrides version parameter they're
+    # also need to override sources, to avoid mistakes
+    version = "2.10.5";
   in
   {
     "${version}-x86_64-darwin" = fetchurl {
@@ -30,6 +33,9 @@
   }
 }:
 
+assert version != null && version != "";
+assert sources != null && (builtins.isAttrs sources);
+
 stdenv.mkDerivation {
   pname = "dart";
   inherit version;
